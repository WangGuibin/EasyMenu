//
//  UIButton+EasyMenu.h
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import <UIKit/UIKit.h>
#import "UIView+EasyMenu.h"
#import "EasyMenuConfig.h"

@class EasyMenuItem;

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(13.0))
@interface UIButton (EasyMenu)

// 为按钮添加常用的菜单选项
- (void)em_addCommonMenuWithCopyText:(nullable NSString *)copyText
                         shareObject:(nullable id)shareObject
                       customActions:(nullable NSArray<EasyMenuItem *> *)customActions;

// 为按钮添加常用的菜单选项，支持触发模式配置
- (void)em_addCommonMenuWithCopyText:(nullable NSString *)copyText
                         shareObject:(nullable id)shareObject
                       customActions:(nullable NSArray<EasyMenuItem *> *)customActions
                         triggerMode:(EasyMenuTriggerMode)triggerMode;

// 便捷方法：创建点击触发的菜单
- (void)em_addTapMenuWithConfig:(EasyMenuConfig *)config;

// 便捷方法：创建长按触发的菜单
- (void)em_addLongPressMenuWithConfig:(EasyMenuConfig *)config;


/// 快速创建选择器菜单
/// - Parameters:
///   - title: 标题
///   - options: 选项
///   - value: 默认选中的值
///   - handler: 回调点击的下标和值
- (void)showSelectMenuWithTitle:(NSString *)title
                        options:(NSArray<NSString *> *)options
                 defaultValue:(NSString *)value
                        handler:(void(^)(NSInteger index,NSString *selectValue))handler;


@end

NS_ASSUME_NONNULL_END
