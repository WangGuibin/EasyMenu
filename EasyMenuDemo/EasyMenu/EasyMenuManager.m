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
    
    // 创建并返回 UIContextMenuConfiguration
    return [UIContextMenuConfiguration configurationWithIdentifier:nil previewProvider:nil actionProvider:^UIMenu * _Nonnull(NSArray<UIMenuElement *> * _Nonnull suggestedActions) {
        return menu;
    }];
}

- (void)contextMenuInteraction:(UIContextMenuInteraction *)interaction willPerformPreviewActionForMenuWithConfiguration:(UIContextMenuConfiguration *)configuration animator:(id<UIContextMenuInteractionAnimating>)animator {
    // 可以在这里添加预览相关的逻辑，当前实现为空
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
            [menuElements addObject:action];
        }
    }
    
    // 构建 UIMenu
    return [UIMenu menuWithTitle:title ?: @"" children:menuElements];
}

@end