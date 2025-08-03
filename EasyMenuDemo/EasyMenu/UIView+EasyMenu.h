#import <UIKit/UIKit.h>

@class EasyMenuConfig;

NS_ASSUME_NONNULL_BEGIN

// 动态菜单提供者 Block
// @param view 触发菜单的视图
// @return 返回一个 EasyMenuConfig 实例，如果返回 nil 则不显示菜单
typedef EasyMenuConfig * _Nullable (^DynamicMenuProvider)(__kindof UIView *view);

API_AVAILABLE(ios(13.0))
@interface UIView (EasyMenu)

// 绑定一个静态配置的菜单
- (void)em_addMenuWithConfig:(EasyMenuConfig *)config;

// 绑定一个动态生成的菜单
// 这个 block 会在每次菜单即将显示时调用
- (void)em_addMenuWithDynamicProvider:(DynamicMenuProvider)provider;

// 移除菜单
- (void)em_removeMenu;

@end

NS_ASSUME_NONNULL_END