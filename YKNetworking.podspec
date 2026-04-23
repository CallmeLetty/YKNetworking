Pod::Spec.new do |s|
  s.name             = 'YKNetworking'
  s.version          = '0.1.0'
  s.summary          = 'Apple-first helpers for adaptive networking with URLSession and Network.framework.'
  s.description      = <<-DESC
YKNetworking encodes Apple guidance for adaptive networking: describe constrained and expensive access with
URLSessionConfiguration, prefer waitsForConnectivity over reachability preflight, surface NWPath snapshots for
user-visible status, and align NWParameters with the same constraints. Open Package.swift in Xcode for the
native Swift package project, unit tests, and the optional YKNetworkingSmoke scheme.
                       DESC
  s.homepage         = 'https://github.com/yakamoz/YKNetworking'
  s.license          = { :type => 'MIT', :file => 'LICENSE' }
  s.author           = { 'YKNetworking' => 'yknetworking@example.com' }
  s.source           = { :git => 'https://github.com/yakamoz/YKNetworking.git', :tag => s.version.to_s }
  s.swift_versions   = ['6.0']
  s.ios.deployment_target = '15.0'
  s.osx.deployment_target = '12.0'
  s.tvos.deployment_target = '15.0'
  s.watchos.deployment_target = '8.0'
  s.source_files     = 'Sources/YKNetworking/**/*.swift'
  s.frameworks       = 'Foundation', 'Network'
  s.requires_arc     = true
end
