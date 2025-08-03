//
//  EasyMenuDemo.m
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import "EasyMenuDemo.h"

@implementation EasyMenuDemo

+ (UIButton *)createButtonWithBasicMenu {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"长按显示基础菜单" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor systemBlueColor] forState:UIControlStateNormal];
    button.backgroundColor = [UIColor systemGray6Color];
    button.layer.cornerRadius = 8;
    [button sizeToFit];
    
    // 添加基础菜单
    EasyMenuConfig *config = [EasyMenuConfig configWithTitle:@"基础菜单" items:@[
        [EasyMenuItem itemWithTitle:@"选项1" image:[EasyMenuCompatibility safeSystemImageNamed:@"1.circle"] handler:^{
            NSLog(@"点击了选项1");
        }],
        [EasyMenuItem itemWithTitle:@"选项2" image:[EasyMenuCompatibility safeSystemImageNamed:@"2.circle"] handler:^{
            NSLog(@"点击了选项2");
        }],
        [EasyMenuItem itemWithTitle:@"选项3" image:[EasyMenuCompatibility safeSystemImageNamed:@"3.circle"] handler:^{
            NSLog(@"点击了选项3");
        }]
    ]];
    
    [button em_addMenuWithConfig:config];
    return button;
}

+ (UIButton *)createButtonWithAdvancedMenuForViewController:(UIViewController *)viewController {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"长按显示高级菜单" forState:UIControlStateNormal];
    [button setTitleColor:[UIColor systemBlueColor] forState:UIControlStateNormal];
    button.backgroundColor = [UIColor systemGray5Color];
    button.layer.cornerRadius = 8;
    [button sizeToFit];
    
    // 使用便捷方法添加常用菜单
    NSString *shareText = @"来自 EasyMenu 的分享内容";
    [button em_addCommonMenuWithCopyText:shareText 
                             shareObject:shareText 
                           customActions:@[
        [EasyMenuItem itemWithTitle:@"自定义操作" 
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"star"] 
                            handler:^{
            NSLog(@"执行自定义操作");
        }]
    ]];
    
    return button;
}

+ (void)configureBasicMenuForTableView:(UITableView *)tableView 
                        withDataSource:(NSArray<NSString *> *)dataSource {
    // 为整个表格添加菜单
    [tableView em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *view) {
        return [EasyMenuConfig configWithTitle:@"表格操作" items:@[
            [EasyMenuItem itemWithTitle:@"刷新" image:[EasyMenuCompatibility safeSystemImageNamed:@"arrow.clockwise"] handler:^{
                NSLog(@"刷新表格");
            }],
            [EasyMenuItem itemWithTitle:@"设置" image:[EasyMenuCompatibility safeSystemImageNamed:@"gear"] handler:^{
                NSLog(@"打开设置");
            }]
        ]];
    }];
}

+ (void)configureAdvancedMenuForTableView:(UITableView *)tableView 
                           withDataSource:(NSMutableArray<NSString *> *)dataSource
                           viewController:(UIViewController *)viewController {
    
    [tableView em_enableContextMenuWithEditHandler:^(NSIndexPath *indexPath) {
        NSLog(@"编辑行: %ld", (long)indexPath.row);
        // 这里可以实现编辑逻辑
        UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"编辑" 
                                                                       message:[NSString stringWithFormat:@"编辑项目: %@", dataSource[indexPath.row]]
                                                                preferredStyle:UIAlertControllerStyleAlert];
        [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
        [viewController presentViewController:alert animated:YES completion:nil];
        
    } deleteHandler:^(NSIndexPath *indexPath) {
        NSLog(@"删除行: %ld", (long)indexPath.row);
        // 实现删除逻辑
        if (indexPath.row < dataSource.count) {
            [dataSource removeObjectAtIndex:indexPath.row];
            [tableView deleteRowsAtIndexPaths:@[indexPath] withRowAnimation:UITableViewRowAnimationFade];
        }
        
    } shareHandler:^(NSIndexPath *indexPath, id data) {
        NSLog(@"分享行: %ld", (long)indexPath.row);
        // 实现分享逻辑
        NSString *shareContent = dataSource[indexPath.row];
        UIActivityViewController *activityVC = [[UIActivityViewController alloc] 
            initWithActivityItems:@[shareContent] 
            applicationActivities:nil];
        [viewController presentViewController:activityVC animated:YES completion:nil];
    }];
}

+ (void)runCompatibilityTest {
    NSLog(@"=== EasyMenu 兼容性测试 ===");
    NSLog(@"系统版本: %@", [EasyMenuCompatibility systemVersionInfo]);
    NSLog(@"EasyMenu 支持: %@", [EasyMenuCompatibility isEasyMenuSupported] ? @"是" : @"否");
    
    // 测试图标兼容性
    NSArray *testIcons = @[@"doc.on.doc", @"square.and.arrow.up", @"trash", @"pencil", @"gear"];
    for (NSString *iconName in testIcons) {
        BOOL isAvailable = [EasyMenuCompatibility isSystemImageAvailable:iconName];
        NSLog(@"图标 %@: %@", iconName, isAvailable ? @"可用" : @"不可用");
    }
    
    NSLog(@"=== 测试完成 ===");
}

@end