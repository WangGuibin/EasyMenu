//
//  EasyMenuCompatibility.h
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

/**
 * 兼容性检查工具类
 */
@interface EasyMenuCompatibility : NSObject

/// 检查当前系统是否支持 EasyMenu
+ (BOOL)isEasyMenuSupported;

/// 检查当前系统是否支持按钮点击触发菜单 (iOS 14.0+)
+ (BOOL)isButtonTapMenuSupported;

/// 获取系统版本信息
+ (NSString *)systemVersionInfo;

/// 检查是否支持特定的 SF Symbols
+ (BOOL)isSystemImageAvailable:(NSString *)imageName;

/// 安全创建系统图像，如果不支持则返回 nil
+ (nullable UIImage *)safeSystemImageNamed:(NSString *)imageName;

@end

NS_ASSUME_NONNULL_END