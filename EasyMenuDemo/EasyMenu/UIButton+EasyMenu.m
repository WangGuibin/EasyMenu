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