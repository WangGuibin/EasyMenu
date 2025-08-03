//
//  UITableView+EasyMenu.h
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import <UIKit/UIKit.h>
#import "UIView+EasyMenu.h"

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(13.0))
@interface UITableView (EasyMenu)

// 为表格添加基础的上下文菜单支持
- (void)em_enableContextMenuWithEditHandler:(nullable void(^)(NSIndexPath *indexPath))editHandler
                              deleteHandler:(nullable void(^)(NSIndexPath *indexPath))deleteHandler
                               shareHandler:(nullable void(^)(NSIndexPath *indexPath, id data))shareHandler;

@end

NS_ASSUME_NONNULL_END