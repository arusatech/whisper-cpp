Pod::Spec.new do |s|
  s.name = 'CapacitorWhisperCpp'
  s.version = '0.1.0'
  s.summary = 'Capacitor plugin for on-device speech transcription using whisper.cpp'
  s.license = 'MIT'
  s.homepage = 'https://example.com/whisper-cpp'
  s.authors = { 'Your Name' => 'you@example.com' }
  s.source = { :git => 'https://example.com/repo.git', :tag => s.version.to_s }
  s.ios.deployment_target  = '13.0'
  s.dependency 'Capacitor', '~> 7.0'

  # Include Capacitor plugin ObjC/Swift and whisper.rn sources
  s.source_files = 'ios/Plugin/*.{h,m,mm}', '../whisper.rn/ios/**/*.{h,m,mm}', '../whisper.rn/cpp/**/*.{h,cpp,hpp,c,m,mm}'
  s.resources = '../whisper.rn/cpp/**/*.{metallib}'

  s.pod_target_xcconfig = {
    'OTHER_LDFLAGS' => '-framework Accelerate -framework Foundation -framework Metal -framework MetalKit' ,
    'OTHER_CPLUSPLUSFLAGS' => '-std=c++17'
  }
end


