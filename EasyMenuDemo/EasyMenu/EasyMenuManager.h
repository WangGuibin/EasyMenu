#import <UIKit/UIKit.h>
#import "UIView+EasyMenu.h"

@class EasyMenuConfig;

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(13.0))
@interface EasyMenuManager : NSObject <UIContextMenuInteractionDelegate>

// 通过静态配置初始化
- (instancetype)initWithConfig:(EasyMenuConfig *)config;

// 通过动态提供者初始化
- (instancetype)initWithDynamicProvider:(DynamicMenuProvider)provider;

// 暴露 interaction 以便在 Category 中使用
@property (nonatomic, strong, readonly) UIContextMenuInteraction *interaction;

@end

NS_ASSUME_NONNULL_END
