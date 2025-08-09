#import <Foundation/Foundation.h>
#import <Capacitor/Capacitor.h>

CAP_PLUGIN(WhisperCpp, "WhisperCpp",
           CAP_PLUGIN_METHOD(initContext, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(releaseContext, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(releaseAllContexts, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(transcribeFile, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(transcribeData, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(startRealtimeTranscribe, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(abortTranscribe, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(bench, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(initVadContext, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(releaseVadContext, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(releaseAllVadContexts, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(vadDetectSpeech, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(vadDetectSpeechFile, CAPPluginReturnPromise);
           CAP_PLUGIN_METHOD(toggleNativeLog, CAPPluginReturnPromise);
)


