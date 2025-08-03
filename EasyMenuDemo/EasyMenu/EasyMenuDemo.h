//
//  EasyMenuDemo.h
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//  Demo 示例和测试用例
//

#import <UIKit/UIKit.h>
#import "EasyMenu.h"

NS_ASSUME_NONNULL_BEGIN

/**
 * EasyMenu 使用示例和测试类
 */
@interface EasyMenuDemo : NSObject

/// 创建基础按钮菜单示例
+ (UIButton *)createButtonWithBasicMenu;

/// 创建高级按钮菜单示例（包含复制和分享功能）
+ (UIButton *)createButtonWithAdvancedMenuForViewController:(UIViewController *)viewController;

/// 为表格视图配置基础菜单
+ (void)configureBasicMenuForTableView:(UITableView *)tableView 
                        withDataSource:(NSArray<NSString *> *)dataSource;

/// 为表格视图配置高级菜单（包含编辑、删除、分享功能）
+ (void)configureAdvancedMenuForTableView:(UITableView *)tableView 
                           withDataSource:(NSMutableArray<NSString *> *)dataSource
                           viewController:(UIViewController *)viewController;

/// 运行兼容性测试
+ (void)runCompatibilityTest;

@end

NS_ASSUME_NONNULL_END