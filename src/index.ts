import { registerPlugin } from '@capacitor/core'

import type { WhisperCppPlugin } from './definitions'

export const WhisperCpp = registerPlugin<WhisperCppPlugin>('WhisperCpp', {
  web: () => import('./web').then(m => new m.WhisperCppWeb()),
})

export * from './definitions'


