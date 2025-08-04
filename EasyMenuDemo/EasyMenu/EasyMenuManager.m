#import "EasyMenuManager.h"
#import "UIView+EasyMenu.h"
#import "EasyMenuItem.h"
#import "EasyMenuConfig.h"

@interface EasyMenuManager ()

@property (nonatomic, strong) EasyMenuConfig *config;
@property (nonatomic, copy) DynamicMenuProvider dynamicProvider;

@end

@implementation EasyMenuManager

- (instancetype)initWithConfig:(EasyMenuConfig *)config {
    if (self = [super init]) {
        _config = config;
        _interaction = [[UIContextMenuInteraction alloc] initWithDelegate:self];
    }
    return self;
}

- (instancetype)initWithDynamicProvider:(DynamicMenuProvider)provider {
    if (self = [super init]) {
        _dynamicProvider = [provider copy];
        _interaction = [[UIContextMenuInteraction alloc] initWithDelegate:self];
    }
    return self;
}

#pragma mark - UIContextMenuInteractionDelegate

- (UIContextMenuConfiguration *)contextMenuInteraction:(UIContextMenuInteraction *)interaction configurationForMenuAtLocation:(CGPoint)location {
    // 获取当前视图
    UIView *sourceView = interaction.view;
    if (!sourceView) return nil;
    
    // 根据初始化方式获取配置
    EasyMenuConfig *currentConfig = nil;
    if (self.dynamicProvider) {
        // 动态模式
        currentConfig = self.dynamicProvider(sourceView);
        // 如果 block 返回 nil，则不显示菜单
        if (!currentConfig) return nil;
    } else {
        // 静态模式
        currentConfig = self.config;
    }
    
    // 将 EasyMenuConfig 转换为 UIMenu
    UIMenu *menu = [self menuFromItems:currentConfig.items withTitle:currentConfig.title];
    
    // 准备预览提供者
    UIContextMenuContentPreviewProvider previewProvider = nil;
    if (currentConfig.previewProvider || [self hasPreviewProviderInItems:currentConfig.items]) {
        previewProvider = ^UIViewController * _Nullable{
            // 优先使用配置级别的预览提供者
            if (currentConfig.previewProvider) {
                return currentConfig.previewProvider();
            }
            // 否则查找菜单项中的预览提供者
            return [self findPreviewProviderInItems:currentConfig.items]();
        };
    }
    
    // 创建并返回 UIContextMenuConfiguration
    return [UIContextMenuConfiguration configurationWithIdentifier:nil 
                                                   previewProvider:previewProvider 
                                                    actionProvider:^UIMenu * _Nonnull(NSArray<UIMenuElement *> * _Nonnull suggestedActions) {
        return menu;
    }];
}

- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionAnimating>)animator {
    // 获取当前配置
    EasyMenuConfig *currentConfig = nil;
    UIView *sourceView = interaction.view;
    
    if (self.dynamicProvider) {
        currentConfig = self.dynamicProvider(sourceView);
    } else {
        currentConfig = self.config;
    }
    
    if (!currentConfig) return;
    
    // 在动画完成后执行跳转
    [animator addCompletion:^{
        if (currentConfig.previewActionHandler) {
            currentConfig.previewActionHandler();
        } else {
            // 查找菜单项中的提交处理器
            [self executeCommitHandlerInItems:currentConfig.items];
        }
    }];
}

#pragma mark - Private Methods

- (UIMenu *)menuFromItems:(NSArray<EasyMenuItem *> *)items withTitle:(nullable NSString *)title {
    NSMutableArray<UIMenuElement *> *menuElements = [NSMutableArray array];
    
    for (EasyMenuItem *item in items) {
        if (item.children && item.children.count > 0) {
            // 子菜单
            UIMenu *subMenu = [self menuFromItems:item.children withTitle:item.title];
            [menuElements addObject:subMenu];
        } else {
            // 普通菜单项
            UIAction *action = [UIAction actionWithTitle:item.title 
                                                   image:item.image 
                                              identifier:nil 
                                                 handler:^(__kindof UIAction * _Nonnull action) {
                if (item.handler) {
                    item.handler();
                }
            }];
            
            // 应用状态和属性设置 (iOS 13.0+)
            if (@available(iOS 13.0, *)) {
                action.state = item.state;
                action.attributes = item.attributes;
            }
            
            [menuElements addObject:action];
        }
    }
    
    // 构建 UIMenu
    return [UIMenu menuWithTitle:title ?: @"" children:menuElements];
}

// 检查菜单项中是否有预览提供者
- (BOOL)hasPreviewProviderInItems:(NSArray<EasyMenuItem *> *)items {
    for (EasyMenuItem *item in items) {
        if (item.previewProvider) {
            return YES;
        }
        if (item.children && [self hasPreviewProviderInItems:item.children]) {
            return YES;
        }
    }
    return NO;
}

// 查找第一个预览提供者
- (UIViewController * (^)(void))findPreviewProviderInItems:(NSArray<EasyMenuItem *> *)items {
    for (EasyMenuItem *item in items) {
        if (item.previewProvider) {
            return item.previewProvider;
        }
        if (item.children) {
            UIViewController * (^provider)(void) = [self findPreviewProviderInItems:item.children];
            if (provider) {
                return provider;
            }
        }
    }
    return nil;
}

// 执行提交处理器
- (void)executeCommitHandlerInItems:(NSArray<EasyMenuItem *> *)items {
    for (EasyMenuItem *item in items) {
        if (item.commitHandler && item.previewProvider) {
            UIViewController *previewVC = item.previewProvider();
            if (previewVC) {
                item.commitHandler(previewVC);
                return;
            }
        }
        if (item.children) {
            [self executeCommitHandlerInItems:item.children];
        }
    }
}

@end