import { WebPlugin } from '@capacitor/core'
import type {
  BenchResult,
  InitContextOptions,
  InitContextResult,
  InitVadContextOptions,
  InitVadContextResult,
  TranscribeOptions,
  TranscribeResult,
  VadOptions,
  VadSegment,
  WhisperCppPlugin,
} from './definitions'

export class WhisperCppWeb extends WebPlugin implements WhisperCppPlugin {
  initContext(_options: InitContextOptions): Promise<InitContextResult> {
    throw this.unimplemented('Method not implemented on web.')
  }
  releaseContext(_options: { contextId: number }): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
  releaseAllContexts(): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
  transcribeFile(_options: {
    contextId: number
    jobId: number
    pathOrBase64: string
    transcribe: TranscribeOptions & { onProgress?: boolean; onNewSegments?: boolean }
  }): Promise<TranscribeResult> {
    throw this.unimplemented('Method not implemented on web.')
  }
  transcribeData(_options: {
    contextId: number
    jobId: number
    dataBase64: string
    transcribe: TranscribeOptions & { onProgress?: boolean; onNewSegments?: boolean }
  }): Promise<TranscribeResult> {
    throw this.unimplemented('Method not implemented on web.')
  }
  startRealtimeTranscribe(_options: {
    contextId: number
    jobId: number
    transcribe: TranscribeOptions
  }): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
  abortTranscribe(_options: { contextId: number; jobId: number }): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
  bench(_options: { contextId: number; maxThreads: number }): Promise<BenchResult> {
    throw this.unimplemented('Method not implemented on web.')
  }
  initVadContext(_options: InitVadContextOptions): Promise<InitVadContextResult> {
    throw this.unimplemented('Method not implemented on web.')
  }
  releaseVadContext(_options: { contextId: number }): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
  releaseAllVadContexts(): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
  vadDetectSpeech(_options: {
    contextId: number
    audioDataBase64: string
    vad?: VadOptions
  }): Promise<{ segments: VadSegment[] }> {
    throw this.unimplemented('Method not implemented on web.')
  }
  vadDetectSpeechFile(_options: {
    contextId: number
    filePathOrBase64: string
    vad?: VadOptions
  }): Promise<{ segments: VadSegment[] }> {
    throw this.unimplemented('Method not implemented on web.')
  }
  toggleNativeLog(_options: { enabled: boolean }): Promise<void> {
    throw this.unimplemented('Method not implemented on web.')
  }
}

export const WhisperCpp = new WhisperCppWeb()


