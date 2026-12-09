#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint pinwheel.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'pinwheel'
  s.version          = '4.3.0'
  s.summary          = 'Flutter plugin for the Pinwheel Link SDK.'
  s.description      = <<-DESC
Flutter plugin wrapping the native Pinwheel iOS and Android Link SDKs.
                       DESC
  s.homepage         = 'https://github.com/underdog-tech/pinwheel-flutter-sdk'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Pinwheel' => 'eng@getpinwheel.com' }
  s.source           = { :path => '.' }
  s.source_files     = 'pinwheel/Sources/pinwheel/**/*.swift'
  s.vendored_frameworks = 'pinwheel/Frameworks/PinwheelSDK.xcframework'
  s.dependency 'Flutter'
  s.platform = :ios, '15.0'

  # Flutter.framework does not contain an i386 slice.
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES', 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386' }
  s.swift_version = '5.0'
end
