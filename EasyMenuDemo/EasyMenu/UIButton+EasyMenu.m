//
//  UIButton+EasyMenu.m
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import "UIButton+EasyMenu.h"
#import "EasyMenuItem.h"
#import "EasyMenuConfig.h"
#import "EasyMenuCompatibility.h"

@implementation UIButton (EasyMenu)

- (void)em_addCommonMenuWithCopyText:(nullable NSString *)copyText
                         shareObject:(nullable id)shareObject 
                       customActions:(nullable NSArray<EasyMenuItem *> *)customActions {
    [self em_addCommonMenuWithCopyText:copyText 
                           shareObject:shareObject 
                         customActions:customActions 
                           triggerMode:EasyMenuTriggerModeLongPress];
}

- (void)em_addCommonMenuWithCopyText:(nullable NSString *)copyText
                         shareObject:(nullable id)shareObject 
                       customActions:(nullable NSArray<EasyMenuItem *> *)customActions
                         triggerMode:(EasyMenuTriggerMode)triggerMode {
    
    NSMutableArray<EasyMenuItem *> *menuItems = [NSMutableArray array];
    
    // 添加复制选项
    if (copyText) {
        [menuItems addObject:[EasyMenuItem itemWithTitle:@"复制" 
                                                   image:[EasyMenuCompatibility safeSystemImageNamed:@"doc.on.doc"] 
                                                 handler:^{
            UIPasteboard.generalPasteboard.string = copyText;
            NSLog(@"已复制: %@", copyText);
        }]];
    }
    
    // 添加分享选项
    if (shareObject) {
        [menuItems addObject:[EasyMenuItem itemWithTitle:@"分享" 
                                                   image:[EasyMenuCompatibility safeSystemImageNamed:@"square.and.arrow.up"] 
                                                 handler:^{
            // 获取当前视图控制器
            UIViewController *viewController = [self findViewController];
            if (viewController) {
                UIActivityViewController *activityVC = [[UIActivityViewController alloc] 
                    initWithActivityItems:@[shareObject] 
                    applicationActivities:nil];
                [viewController presentViewController:activityVC animated:YES completion:nil];
            }
        }]];
    }
    
    // 添加自定义操作
    if (customActions) {
        [menuItems addObjectsFromArray:customActions];
    }
    
    if (menuItems.count > 0) {
        EasyMenuConfig *config = [EasyMenuConfig configWithTitle:nil items:menuItems triggerMode:triggerMode];
        [self em_addMenuWithConfig:config];
    }
}

- (void)em_addTapMenuWithConfig:(EasyMenuConfig *)config {
    EasyMenuConfig *tapConfig = [EasyMenuConfig configWithTitle:config.title 
                                                          items:config.items 
                                                    triggerMode:EasyMenuTriggerModeTap];
    [self em_addMenuWithConfig:tapConfig];
}

- (void)em_addLongPressMenuWithConfig:(EasyMenuConfig *)config {
    EasyMenuConfig *longPressConfig = [EasyMenuConfig configWithTitle:config.title 
                                                                 items:config.items 
                                                           triggerMode:EasyMenuTriggerModeLongPress];
    [self em_addMenuWithConfig:longPressConfig];
}



/// 快速创建选择器菜单
/// - Parameters:
///   - title: 标题
///   - options: 选项
///   - value: 默认选中的值
///   - handler: 回调点击的下标和值
- (void)showSelectMenuWithTitle:(NSString *)title
                        options:(NSArray<NSString *> *)options
                 defaultValue:(NSString *)value
                      handler:(void(^)(NSInteger index,NSString *selectValue))handler{
    UIImage *normalImg = [EasyMenuCompatibility safeSystemImageNamed:@"circle"];
    UIImage *selImg = [EasyMenuCompatibility safeSystemImageNamed:@"checkmark.circle.fill"];
    NSInteger current = [options indexOfObject:value];
    NSMutableArray<EasyMenuItem *> *styledItems = [NSMutableArray array];
    [options enumerateObjectsUsingBlock:^(NSString * _Nonnull obj, NSUInteger idx, BOOL * _Nonnull stop) {
        if (idx == current) {
            //选中的菜单
            EasyMenuItem *checkedItem = [EasyMenuItem itemWithTitle:obj
                                                              image:selImg
                                                            handler:^{
                !handler? : handler(idx,obj);
            }
                                                              state:UIMenuElementStateOn
                                                         attributes:0];
            [styledItems addObject:checkedItem];
        }else{
            // 普通菜单项
            EasyMenuItem *normalItem = [EasyMenuItem itemWithTitle:obj
                                                             image:normalImg
                                                           handler:^{
                    !handler? : handler(idx,obj);
                    [self setTitle:obj forState:UIControlStateNormal];
                    [self em_removeMenu];
                [self showSelectMenuWithTitle:title options:options defaultValue:obj handler:^(NSInteger index, NSString * _Nonnull selectValue) {
                    handler(index,selectValue);
                }];
            }];
            [styledItems addObject:normalItem];
        }
    }];
    EasyMenuConfig *styledConfig = [EasyMenuConfig configWithTitle:title items:styledItems triggerMode:(EasyMenuTriggerModeTap)];
    [self em_addMenuWithConfig:styledConfig];
}


// 辅助方法：查找当前视图控制器
- (UIViewController *)findViewController {
    UIResponder *responder = self;
    while (responder) {
        if ([responder isKindOfClass:[UIViewController class]]) {
            return (UIViewController *)responder;
        }
        responder = responder.nextResponder;
    }
    return nil;
}

@end
