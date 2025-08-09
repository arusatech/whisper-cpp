#import <Capacitor/Capacitor.h>
#import "Plugin.h"
#import "RNWhisperContext.h"
#import "RNWhisperDownloader.h"
#import "RNWhisperAudioUtils.h"

@implementation WhisperCpp {
  NSMutableDictionary<NSNumber *, RNWhisperContext *> *contexts;
}

- (instancetype)init {
  self = [super init];
  if (self) {
    contexts = [NSMutableDictionary new];
  }
  return self;
}

- (void)initContext:(CAPPluginCall *)call {
  NSString *modelPath = [call getString:@"filePath" defaultValue:nil];
  if (modelPath == nil) {
    [call reject:@"Missing filePath"];
    return;
  }
  BOOL isBundleAsset = [[call getBool:@"isBundleAsset" defaultValue:@(NO)] boolValue];
  BOOL useGpu = [[call getBool:@"useGpu" defaultValue:@(YES)] boolValue];
  BOOL useCoreMLIos = [[call getBool:@"useCoreMLIos" defaultValue:@(YES)] boolValue];
  BOOL useFlashAttn = [[call getBool:@"useFlashAttn" defaultValue:@(NO)] boolValue];

  // Optional coreML assets download in dev (same contract as whisper.rn)
  NSDictionary *coreMLModelAsset = [call getObject:@"coreMLModelAsset"];
  if (coreMLModelAsset != nil) {
    NSArray *assets = coreMLModelAsset[@"assets"];
    NSString *filename = coreMLModelAsset[@"filename"];
    if (assets && filename) {
      for (id asset in assets) {
        if ([asset isKindOfClass:[NSString class]]) {
          NSString *uri = (NSString *)asset;
          if ([uri hasPrefix:@"http://"] || [uri hasPrefix:@"https://"]) {
            [RNWhisperDownloader downloadFile:uri toFile:[NSString stringWithFormat:@"%@/%@", filename, uri.lastPathComponent]];
          }
        }
      }
    }
  }

  NSString *path = modelPath;
  if ([path hasPrefix:@"http://"] || [path hasPrefix:@"https://"]) {
    path = [RNWhisperDownloader downloadFile:path toFile:nil];
  }
  if (isBundleAsset) {
    path = [[NSBundle mainBundle] pathForResource:modelPath ofType:nil];
  }

  int contextId = arc4random_uniform(1000000);
  RNWhisperContext *context = [RNWhisperContext
    initWithModelPath:path
    contextId:contextId
    noCoreML:!useCoreMLIos
    noMetal:!useGpu
    useFlashAttn:useFlashAttn
  ];
  if ([context getContext] == NULL) {
    [call reject:@"Failed to load the model"];
    return;
  }
  contexts[@(contextId)] = context;
  [call resolve:@{ @"contextId": @(contextId),
                   @"gpu": @([context isMetalEnabled]),
                   @"reasonNoGPU": [context reasonNoMetal] ?: @"" }];
}

- (void)releaseContext:(CAPPluginCall *)call {
  NSNumber *contextId = [call getNumber:@"contextId" defaultValue:nil];
  if (contextId == nil) { [call reject:@"Missing contextId"]; return; }
  RNWhisperContext *context = contexts[contextId];
  if (!context) { [call reject:@"Context not found"]; return; }
  [context invalidate];
  [contexts removeObjectForKey:contextId];
  [call resolve:nil];
}

- (void)releaseAllContexts:(CAPPluginCall *)call {
  for (NSNumber *key in contexts) {
    RNWhisperContext *context = contexts[key];
    [context invalidate];
  }
  [contexts removeAllObjects];
  [call resolve:nil];
}

- (void)transcribeFile:(CAPPluginCall *)call {
  NSNumber *contextIdNum = [call getNumber:@"contextId" defaultValue:nil];
  NSNumber *jobIdNum = [call getNumber:@"jobId" defaultValue:nil];
  NSString *pathOrBase64 = [call getString:@"pathOrBase64" defaultValue:nil];
  NSDictionary *options = [call getObject:@"transcribe"] ?: @{};
  if (!contextIdNum || !jobIdNum || !pathOrBase64) { [call reject:@"Missing parameters"]; return; }
  RNWhisperContext *context = contexts[contextIdNum];
  if (!context) { [call reject:@"Context not found"]; return; }

  // Decode audio to float*
  float *data = nil; int count = 0;
  if ([pathOrBase64 hasPrefix:@"http://"] || [pathOrBase64 hasPrefix:@"https://"]) {
    NSString *p = [RNWhisperDownloader downloadFile:pathOrBase64 toFile:nil];
    data = [RNWhisperAudioUtils decodeWaveFile:p count:&count];
  } else if ([pathOrBase64 hasPrefix:@"data:audio/wav;base64,"]) {
    NSData *waveData = [[NSData alloc] initWithBase64EncodedString:[pathOrBase64 substringFromIndex:22] options:0];
    data = [RNWhisperAudioUtils decodeWaveData:waveData count:&count cutHeader:YES];
  } else {
    data = [RNWhisperAudioUtils decodeWaveFile:pathOrBase64 count:&count];
  }
  if (data == nil) { [call reject:@"Invalid file"]; return; }

  __weak typeof(self) weakSelf = self;
  [context transcribeData:jobIdNum.intValue
               audioData:data
          audioDataCount:count
                 options:options
              onProgress:^(int progress) {
                __strong typeof(self) strongSelf = weakSelf;
                if (!strongSelf) return;
                [strongSelf notifyListeners:@"transcribeProgress"
                                      data:@{ @"contextId": contextIdNum, @"jobId": jobIdNum, @"progress": @(progress) }];
              }
           onNewSegments:^(NSDictionary *result) {
                __strong typeof(self) strongSelf = weakSelf;
                if (!strongSelf) return;
                [strongSelf notifyListeners:@"transcribeNewSegments"
                                      data:@{ @"contextId": contextIdNum, @"jobId": jobIdNum, @"result": result ?: @{} }];
              }
                   onEnd:^(int code) {
                     if (code != 0 && code != 999) {
                       [call reject:[NSString stringWithFormat:@"Failed to transcribe. Code: %d", code]];
                       return;
                     }
                     NSMutableDictionary *ret = [context getTextSegments];
                     ret[@"isAborted"] = @([context isStoppedByAction]);
                     [call resolve:ret];
                   }
  ];
}

- (void)transcribeData:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)startRealtimeTranscribe:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)abortTranscribe:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)bench:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)initVadContext:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)releaseVadContext:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)releaseAllVadContexts:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)vadDetectSpeech:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)vadDetectSpeechFile:(CAPPluginCall *)call { [call unimplemented:@"Not yet implemented on iOS"]; }
- (void)toggleNativeLog:(CAPPluginCall *)call { [call resolve]; }

@end


