import type { PermissionState, PluginListenerHandle } from '@capacitor/core'

// Core types adapted from whisper.rn to a Capacitor-friendly surface

export type TranscribeOptions = {
  language?: string
  translate?: boolean
  maxThreads?: number
  maxContext?: number
  maxLen?: number
  tokenTimestamps?: boolean
  tdrzEnable?: boolean
  wordThold?: number
  offset?: number
  duration?: number
  temperature?: number
  temperatureInc?: number
  beamSize?: number
  bestOf?: number
  prompt?: string
}

export type TranscribeSegment = {
  text: string
  t0: number
  t1: number
}

export type TranscribeResult = {
  result: string
  segments: TranscribeSegment[]
  isAborted: boolean
}

export type CoreMLAsset = {
  uri: string
  filepath: string
}

export type InitContextOptions = {
  filePath: string | number
  isBundleAsset?: boolean
  useCoreMLIos?: boolean
  useGpu?: boolean
  useFlashAttn?: boolean
  // Dev-only: download CoreML assets when filePath/asset uris are remote
  coreMLModelAsset?: {
    filename: string
    assets: Array<string | number>
  }
}

export type InitContextResult = {
  contextId: number
  gpu: boolean
  reasonNoGPU: string
}

export type BenchResult = {
  config: string
  nThreads: number
  encodeMs: number
  decodeMs: number
  batchMs: number
  promptMs: number
}

export type VadOptions = {
  threshold?: number
  minSpeechDurationMs?: number
  minSilenceDurationMs?: number
  maxSpeechDurationS?: number
  speechPadMs?: number
  samplesOverlap?: number
}

export type VadSegment = { t0: number; t1: number }

export type InitVadContextOptions = {
  filePath: string | number
  isBundleAsset?: boolean
  useGpu?: boolean
  nThreads?: number
}

export type InitVadContextResult = {
  contextId: number
  gpu: boolean
  reasonNoGPU: string
}

export type TranscribeProgressEvent = {
  contextId: number
  jobId: number
  progress: number // 0..100
}

export type TranscribeNewSegmentsResult = {
  nNew: number
  totalNNew: number
  result: string
  segments: TranscribeSegment[]
}

export type TranscribeNewSegmentsEvent = {
  contextId: number
  jobId: number
  result: TranscribeNewSegmentsResult
}

export type RealtimeTranscribePayload = {
  isCapturing: boolean
  isStoppedByAction?: boolean
  code: number
  processTime: number
  recordingTime: number
  data?: TranscribeResult
  error?: string
}

export type RealtimeTranscribeEvent = {
  contextId: number
  jobId: number
  payload: RealtimeTranscribePayload
}

export interface WhisperCppPlugin {
  // Context lifecycle
  initContext(options: InitContextOptions): Promise<InitContextResult>
  releaseContext(options: { contextId: number }): Promise<void>
  releaseAllContexts(): Promise<void>

  // Transcribe file or data (base64 wav or raw pcm depending on method)
  transcribeFile(options: {
    contextId: number
    jobId: number
    pathOrBase64: string
    transcribe: TranscribeOptions & { onProgress?: boolean; onNewSegments?: boolean }
  }): Promise<TranscribeResult>

  transcribeData(options: {
    contextId: number
    jobId: number
    dataBase64: string
    transcribe: TranscribeOptions & { onProgress?: boolean; onNewSegments?: boolean }
  }): Promise<TranscribeResult>

  // Realtime
  startRealtimeTranscribe(options: {
    contextId: number
    jobId: number
    transcribe: TranscribeOptions
  }): Promise<void>

  abortTranscribe(options: { contextId: number; jobId: number }): Promise<void>

  // Benchmarks
  bench(options: { contextId: number; maxThreads: number }): Promise<BenchResult>

  // VAD lifecycle
  initVadContext(options: InitVadContextOptions): Promise<InitVadContextResult>
  releaseVadContext(options: { contextId: number }): Promise<void>
  releaseAllVadContexts(): Promise<void>

  // VAD operations
  vadDetectSpeech(options: {
    contextId: number
    audioDataBase64: string
    vad?: VadOptions
  }): Promise<{ segments: VadSegment[] }>

  vadDetectSpeechFile(options: {
    contextId: number
    filePathOrBase64: string
    vad?: VadOptions
  }): Promise<{ segments: VadSegment[] }>

  // Native logging toggle (if supported on platform)
  toggleNativeLog(options: { enabled: boolean }): Promise<void>

  // Events
  addListener(
    eventName: 'transcribeProgress',
    listenerFunc: (event: TranscribeProgressEvent) => void,
  ): Promise<PluginListenerHandle>

  addListener(
    eventName: 'transcribeNewSegments',
    listenerFunc: (event: TranscribeNewSegmentsEvent) => void,
  ): Promise<PluginListenerHandle>

  addListener(
    eventName: 'realtimeTranscribe',
    listenerFunc: (event: RealtimeTranscribeEvent) => void,
  ): Promise<PluginListenerHandle>

  addListener(
    eventName: 'realtimeTranscribeEnd',
    listenerFunc: (event: RealtimeTranscribeEvent) => void,
  ): Promise<PluginListenerHandle>

  removeAllListeners(): Promise<void>
}

// For parity with speech-recognition style permission APIs
export interface PermissionStatus {
  speechRecognition: PermissionState
}


