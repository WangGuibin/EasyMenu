Pod::Spec.new do |spec|
  spec.name         = "EasyMenu"
  spec.version      = "1.0.0"
  spec.summary      = "A modern iOS  Apple-style  interaction menu."
  spec.description  = <<-DESC
    easy menu to use like Apple's menu. 
  DESC

  spec.homepage     = "https://github.com/wangguibin/EasyMenu"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author       = { "CoderWGB" => "CoderWGB@163.com" }
  
  spec.platform     = :ios, "9.0"
  spec.source       = { :git => "https://github.com/wangguibin/EasyMenu", :tag => "#{spec.version}" }
  
  spec.source_files = "EasyMenuDemo/EasyMenu/*.{h,m}"
  spec.public_header_files = "EasyMenuDemo/EasyMenu/*.h"
  
  spec.frameworks = "UIKit", "Foundation"
  spec.requires_arc = true
  
  spec.ios.deployment_target = "9.0"
end
