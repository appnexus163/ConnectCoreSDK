Pod::Spec.new do |s|
  s.name         = 'ConnectSDK-Core'
  s.version      = '1.1.6'
  s.summary      = 'Connect SDK Core: core discovery and device control for TVs and streaming devices.'

  s.description  = <<-DESC
                    The Connect SDK Core contains all of the core classes required for basic operation of Connect SDK.
                    It includes support for several protocols such as Apple TV, DIAL, DLNA, LG Netcast, LG webOS, and Roku,
                    with optional LGCast screen mirroring support via ConnectSDK-Core/LGCast.
                   DESC

  s.homepage     = 'https://github.com/appnexus163/ConnectCoreSDK'
  s.license      = { :type => 'Apache 2.0', :file => 'LICENSE' }
  s.author       = { 'LG Electronics' => 'connectsdk@lge.com' }

  s.source       = { :git => 'https://github.com/appnexus163/ConnectCoreSDK.git',
                     :tag => s.version.to_s }

  s.ios.deployment_target = '12.0'

  s.libraries    = 'z', 'icucore'
  s.requires_arc = true

  s.prefix_header_file = 'ConnectSDK-Prefix.pch'

  s.xcconfig = {
    'OTHER_LDFLAGS' => '$(inherited) -ObjC'
  }

  non_arc_files = [
    'Frameworks/asi-http-request/External/Reachability/*.{h,m}',
    'Frameworks/asi-http-request/Classes/*.{h,m}'
  ]

  s.default_subspecs = 'Core'

  s.subspec 'Core' do |sp|
    sp.source_files  = [
      'ConnectSDK.h',
      'Devices/**/*.{h,m}',
      'Discovery/**/*.{h,m}',
      'Helpers/**/*.{h,m}',
      'Services/**/*.{h,m}',
      'Frameworks/**/*.{h,m}'
    ]

    sp.exclude_files = non_arc_files +
                       [
                         'ConnectSDKTests/**/*',
                         'ConnectSDKAcceptanceTests/**/*',
                         'ConnectSDKIntegrationTests/**/*',
                         'Services/Helpers/LGCast/**/*',
                         'Frameworks/LGCast/**/*'
                       ]

    sp.public_header_files = [
      'ConnectSDK.h',
      'Devices/**/*.h',
      'Discovery/**/*.h',
      'Helpers/**/*.h',
      'Services/*.h',
      'Services/Capabilities/*.h',
      'Services/Commands/*.h',
      'Services/Config/*.h',
      'Services/Helpers/*.h',
      'Services/Sessions/*.h',
      'Frameworks/GCDWebServer/**/*.h',
      'Frameworks/SocketRocket/LGSRWebSocket.h',
      'Frameworks/xswi/XMLWriter.h'
    ]

    sp.private_header_files = [
      'Discovery/**/*_Private.h',
      'Services/*_Private.h',
      'Services/Capabilities/*_Private.h',
      'Services/Commands/*_Private.h',
      'Services/Config/*_Private.h',
      'Services/Helpers/*_Private.h',
      'Services/Sessions/*_Private.h'
    ]

    sp.frameworks = [
      'Foundation',
      'UIKit',
      'SystemConfiguration',
      'AVFoundation',
      'MediaPlayer',
      'CoreGraphics',
      'CFNetwork',
      'ReplayKit'
    ]

    sp.requires_arc = true
    sp.dependency 'ConnectSDK-Core/no-arc'
  end

  s.subspec 'LGCast' do |sp|
    sp.dependency 'ConnectSDK-Core/Core'
    sp.source_files = 'Services/Helpers/LGCast/**/*.{h,m}'
    sp.private_header_files = 'Services/Helpers/LGCast/**/*.h'
    sp.vendored_frameworks = [
      'Frameworks/LGCast/LGCast.xcframework',
      'Frameworks/LGCast/GStreamerForLGCast.xcframework'
    ]
    sp.preserve_paths = [
      'Frameworks/LGCast/LGCast.xcframework',
      'Frameworks/LGCast/GStreamerForLGCast.xcframework'
    ]
    sp.pod_target_xcconfig = {
      'GCC_PREPROCESSOR_DEFINITIONS' => '$(inherited) CONNECTSDK_ENABLE_LGCAST=1'
    }
  end

  s.subspec 'no-arc' do |sp|
    sp.source_files = non_arc_files
    sp.requires_arc = false
    # The legacy Reachability source includes an IPv6 header that Clang modules treat as private.
    sp.compiler_flags = '-w -fno-modules'
  end
end
