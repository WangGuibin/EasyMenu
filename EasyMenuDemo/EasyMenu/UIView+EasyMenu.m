#import "UIView+EasyMenu.h"
#import "EasyMenuManager.h"
#import "EasyMenuCompatibility.h"
#import "EasyMenuConfig.h"
#import "EasyMenuItem.h"
#import <objc/runtime.h>

// 关联对象的键
static char kEasyMenuManagerKey;

@implementation UIView (EasyMenu)

- (void)em_addMenuWithConfig:(EasyMenuConfig *)config {
    // 检查系统版本兼容性
    if (![EasyMenuCompatibility isEasyMenuSupported]) {
        NSLog(@"EasyMenu requires iOS 13.0 or later. Current system: %@", [EasyMenuCompatibility systemVersionInfo]);
        return;
    }
    
    // 检查点击触发模式的兼容性
    if (config.triggerMode == EasyMenuTriggerModeTap) {
        if (![EasyMenuCompatibility isButtonTapMenuSupported]) {
            NSLog(@"Button tap menu requires iOS 14.0 or later. Current system: %@. Falling back to long press mode.", [EasyMenuCompatibility systemVersionInfo]);
            // 创建一个新的配置，使用长按模式
            config = [EasyMenuConfig configWithTitle:config.title items:config.items triggerMode:EasyMenuTriggerModeLongPress];
        } else if (![self isKindOfClass:[UIButton class]]) {
            NSLog(@"Tap trigger mode is only supported for UIButton. Falling back to long press mode for %@", NSStringFromClass([self class]));
            // 创建一个新的配置，使用长按模式
            config = [EasyMenuConfig configWithTitle:config.title items:config.items triggerMode:EasyMenuTriggerModeLongPress];
        }
    }
    
    // 移除可能存在的旧菜单
    [self em_removeMenu];
    
    // 处理 UIButton 的点击触发模式
    if ([self isKindOfClass:[UIButton class]] && config.triggerMode == EasyMenuTriggerModeTap) {
        UIButton *button = (UIButton *)self;
        if (@available(iOS 14.0, *)) {
            // 创建 UIMenu 而不是使用 UIContextMenuInteraction
            UIMenu *menu = [self createMenuFromConfig:config];
            button.menu = menu;
            button.showsMenuAsPrimaryAction = YES;
            EasyMenuManager *manager = [[EasyMenuManager alloc] initWithConfig:config];
            manager.interaction = button.contextMenuInteraction;
            // 保存配置以便后续移除
            objc_setAssociatedObject(self, &kEasyMenuManagerKey, manager, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
            return;
        }
    }
    
    // 使用传统的 UIContextMenuInteraction 方式
    EasyMenuManager *manager = [[EasyMenuManager alloc] initWithConfig:config];
    // 将 manager 与视图关联
    objc_setAssociatedObject(self, &kEasyMenuManagerKey, manager, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    // 添加交互
    [self addInteraction:manager.interaction];
}

- (void)em_addMenuWithDynamicProvider:(DynamicMenuProvider)provider {
    // 检查系统版本兼容性
    if (![EasyMenuCompatibility isEasyMenuSupported]) {
        NSLog(@"EasyMenu requires iOS 13.0 or later. Current system: %@", [EasyMenuCompatibility systemVersionInfo]);
        return;
    }
    
    [self em_removeMenu];
    
    EasyMenuManager *manager = [[EasyMenuManager alloc] initWithDynamicProvider:provider];
    objc_setAssociatedObject(self, &kEasyMenuManagerKey, manager, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
    [self addInteraction:manager.interaction];
}

- (void)em_removeMenu {
    EasyMenuManager *manager = objc_getAssociatedObject(self, &kEasyMenuManagerKey);
    if (manager && manager.interaction) {
        [self removeInteraction:manager.interaction];
    }
    
    // 处理 UIButton 的点击菜单
    if ([self isKindOfClass:[UIButton class]]) {
        UIButton *button = (UIButton *)self;
        if (@available(iOS 14.0, *)) {
            button.menu = nil;
            button.showsMenuAsPrimaryAction = NO;
        }
    }
    
    // 移除关联对象
    objc_setAssociatedObject(self, &kEasyMenuManagerKey, nil, OBJC_ASSOCIATION_RETAIN_NONATOMIC);
}

#pragma mark - Private Methods

- (UIMenu *)createMenuFromConfig:(EasyMenuConfig *)config {
    NSMutableArray<UIMenuElement *> *menuElements = [NSMutableArray array];
    
    for (EasyMenuItem *item in config.items) {
        if (item.children && item.children.count > 0) {
            // 子菜单
            UIMenu *subMenu = [self createMenuFromItems:item.children withTitle:item.title];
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
    
    return [UIMenu menuWithTitle:config.title ?: @"" children:menuElements];
}

- (UIMenu *)createMenuFromItems:(NSArray<EasyMenuItem *> *)items withTitle:(nullable NSString *)title {
    NSMutableArray<UIMenuElement *> *menuElements = [NSMutableArray array];
    
    for (EasyMenuItem *item in items) {
        if (item.children && item.children.count > 0) {
            // 子菜单
            UIMenu *subMenu = [self createMenuFromItems:item.children withTitle:item.title];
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
    
    return [UIMenu menuWithTitle:title ?: @"" children:menuElements];
}

@end
