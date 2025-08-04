Pod::Spec.new do |spec|
  spec.name         = "WGBEasyMenu"
  spec.version      = "1.0.1"
  spec.summary      = "A lightweight iOS context menu library with preview support and rich styling options."
  spec.description  = <<-DESC
    EasyMenu is a lightweight wrapper around UIMenu and UIContextMenuInteraction that provides an extremely simple and easy-to-integrate context menu solution for any UIView. 
    
    Features:
    • Simple declarative API using EasyMenuConfig and EasyMenuItem
    • Preview functionality with long-press preview and force-touch navigation
    • Rich menu styling with state control (selected/disabled/destructive)
    • Support for both static and dynamic menus
    • Automatic lifecycle management
    • Nested submenu support
    • Built-in iOS version compatibility checking
    • Convenience extensions for UIButton and UITableView
  DESC

  spec.homepage     = "https://github.com/wangguibin/EasyMenu"
  spec.license      = { :type => "MIT", :file => "LICENSE" }
  spec.author       = { "CoderWGB" => "CoderWGB@163.com" }
  
  spec.platform     = :ios, "13.0"
  spec.source       = { :git => "https://github.com/wangguibin/EasyMenu.git", :tag => "#{spec.version}" }
  
  spec.source_files = "EasyMenuDemo/EasyMenu/*.{h,m}"
  spec.public_header_files = "EasyMenuDemo/EasyMenu/*.h"
  
  spec.frameworks = "UIKit", "Foundation"
  spec.requires_arc = true
  
  spec.ios.deployment_target = "13.0"
end
