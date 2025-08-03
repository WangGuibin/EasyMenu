//
//  UITableView+EasyMenu.m
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import "UITableView+EasyMenu.h"
#import "EasyMenuItem.h"
#import "EasyMenuConfig.h"
#import "EasyMenuCompatibility.h"
#import <objc/runtime.h>

// 关联对象的键
static char kEditHandlerKey;
static char kDeleteHandlerKey;
static char kShareHandlerKey;

@implementation UITableView (EasyMenu)

- (void)em_enableContextMenuWithEditHandler:(nullable void(^)(NSIndexPath *indexPath))editHandler
                              deleteHandler:(nullable void(^)(NSIndexPath *indexPath))deleteHandler
                               shareHandler:(nullable void(^)(NSIndexPath *indexPath, id data))shareHandler {
    
    // 保存 handler 到关联对象
    objc_setAssociatedObject(self, &kEditHandlerKey, editHandler, OBJC_ASSOCIATION_COPY_NONATOMIC);
    objc_setAssociatedObject(self, &kDeleteHandlerKey, deleteHandler, OBJC_ASSOCIATION_COPY_NONATOMIC);
    objc_setAssociatedObject(self, &kShareHandlerKey, shareHandler, OBJC_ASSOCIATION_COPY_NONATOMIC);
    
    // 添加动态菜单
    __weak typeof(self) weakSelf = self;
    [self em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *view) {
        __strong typeof(weakSelf) strongSelf = weakSelf;
        if (!strongSelf) return nil;
        
        // 尝试获取 indexPath
        NSIndexPath *indexPath = nil;
        if ([view isKindOfClass:[UITableViewCell class]]) {
            indexPath = [strongSelf indexPathForCell:(UITableViewCell *)view];
        }
        
        if (!indexPath) return nil;
        
        NSMutableArray<EasyMenuItem *> *items = [NSMutableArray array];
        
        void(^editHandler)(NSIndexPath *) = objc_getAssociatedObject(strongSelf, &kEditHandlerKey);
        void(^deleteHandler)(NSIndexPath *) = objc_getAssociatedObject(strongSelf, &kDeleteHandlerKey);
        void(^shareHandler)(NSIndexPath *, id) = objc_getAssociatedObject(strongSelf, &kShareHandlerKey);
        
        // 编辑选项
        if (editHandler) {
            [items addObject:[EasyMenuItem itemWithTitle:@"编辑" 
                                                   image:[EasyMenuCompatibility safeSystemImageNamed:@"pencil"] 
                                                 handler:^{
                editHandler(indexPath);
            }]];
        }
        
        // 分享选项
        if (shareHandler) {
            [items addObject:[EasyMenuItem itemWithTitle:@"分享" 
                                                   image:[EasyMenuCompatibility safeSystemImageNamed:@"square.and.arrow.up"] 
                                                 handler:^{
                // 这里可以传递cell数据，简化起见传递indexPath
                shareHandler(indexPath, @(indexPath.row));
            }]];
        }
        
        // 删除选项
        if (deleteHandler) {
            [items addObject:[EasyMenuItem itemWithTitle:@"删除" 
                                                   image:[EasyMenuCompatibility safeSystemImageNamed:@"trash"] 
                                                 handler:^{
                deleteHandler(indexPath);
            }]];
        }
        
        return items.count > 0 ? [EasyMenuConfig configWithTitle:nil items:items] : nil;
    }];
}

@end