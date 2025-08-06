#import "ViewController.h"
#import "PreviewViewController.h"
#import "EasyMenu/UIView+EasyMenu.h"
#import "EasyMenu/UIButton+EasyMenu.h"
#import "EasyMenu/UITableView+EasyMenu.h"
#import "EasyMenu/EasyMenuItem.h"
#import "EasyMenu/EasyMenuConfig.h"
#import "EasyMenu/EasyMenuCompatibility.h"

@interface ViewController ()
@property (nonatomic, strong) UITableView *tableView;
@property (nonatomic, strong) NSArray<NSString *> *dataSource;
@end

@implementation ViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    
    // 检查兼容性
    if (![EasyMenuCompatibility isEasyMenuSupported]) {
        [self showUnsupportedAlert];
        return;
    }
    
    // 初始化数据源
    self.dataSource = @[@"图片1", @"文档2", @"视频3", @"音频4", @"项目5"];
    
    [self setupButton];
    [self setupPreviewButtons];
    [self setupStyledMenuButton];
    [self setupSelectDemo];
    [self setupTableView];
}

- (void)showUnsupportedAlert {
    UIAlertController *alert = [UIAlertController alertControllerWithTitle:@"系统不支持" 
                                                                   message:[NSString stringWithFormat:@"EasyMenu 需要 iOS 13.0 或更高版本\n当前系统: %@", [EasyMenuCompatibility systemVersionInfo]]
                                                            preferredStyle:UIAlertControllerStyleAlert];
    [alert addAction:[UIAlertAction actionWithTitle:@"确定" style:UIAlertActionStyleDefault handler:nil]];
    [self presentViewController:alert animated:YES completion:nil];
}

- (void)setupButton {
    // UIButton 示例 1: 传统长按菜单
    UIButton *longPressButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [longPressButton setTitle:@"长按显示菜单" forState:UIControlStateNormal];
    [longPressButton setTitleColor:[UIColor systemBlueColor] forState:UIControlStateNormal];
    longPressButton.titleLabel.font = [UIFont systemFontOfSize:16];
    longPressButton.backgroundColor = [UIColor systemGray6Color];
    longPressButton.layer.cornerRadius = 8;
    longPressButton.frame = CGRectMake(0, 0, 180, 44);
    longPressButton.center = CGPointMake(self.view.center.x, 100);
    [self.view addSubview:longPressButton];
    
    EasyMenuConfig *longPressConfig = [EasyMenuConfig configWithTitle:@"长按菜单" items:@[
        [EasyMenuItem itemWithTitle:@"复制" image:[EasyMenuCompatibility safeSystemImageNamed:@"doc.on.doc"] handler:^{
            NSLog(@"长按-复制");
        }],
        [EasyMenuItem itemWithTitle:@"分享" image:[EasyMenuCompatibility safeSystemImageNamed:@"square.and.arrow.up"] handler:^{
            NSLog(@"长按-分享");
        }],
        [EasyMenuItem itemWithTitle:@"删除" image:[EasyMenuCompatibility safeSystemImageNamed:@"trash"] handler:^{
            NSLog(@"长按-删除");
        }]
    ]];
    [longPressButton em_addMenuWithConfig:longPressConfig];
    
    // UIButton 示例 2: 点击触发菜单 (iOS 14.0+)
    if ([EasyMenuCompatibility isButtonTapMenuSupported]) {
        UIButton *tapButton = [UIButton buttonWithType:UIButtonTypeSystem];
        [tapButton setTitle:@"点击显示菜单" forState:UIControlStateNormal];
        [tapButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
        tapButton.titleLabel.font = [UIFont systemFontOfSize:16];
        tapButton.backgroundColor = [UIColor systemBlueColor];
        tapButton.layer.cornerRadius = 8;
        tapButton.frame = CGRectMake(0, 0, 180, 44);
        tapButton.center = CGPointMake(self.view.center.x, 150);
        [self.view addSubview:tapButton];
        
        // 使用便捷方法创建点击菜单
        [tapButton em_addCommonMenuWithCopyText:@"点击菜单的复制内容" 
                                    shareObject:@"点击菜单的分享内容" 
                                  customActions:@[
            [EasyMenuItem itemWithTitle:@"特殊操作" image:[EasyMenuCompatibility safeSystemImageNamed:@"star"] handler:^{
                NSLog(@"点击-特殊操作");
            }]
        ] triggerMode:EasyMenuTriggerModeTap];
        
        // 添加提示标签
        UILabel *tapHintLabel = [[UILabel alloc] init];
        tapHintLabel.text = @"✨ iOS 14.0+ 点击触发";
        tapHintLabel.font = [UIFont systemFontOfSize:12];
        tapHintLabel.textColor = [UIColor systemGrayColor];
        tapHintLabel.textAlignment = NSTextAlignmentCenter;
        [tapHintLabel sizeToFit];
        tapHintLabel.center = CGPointMake(self.view.center.x, 175);
        [self.view addSubview:tapHintLabel];
    } else {
        // 兼容性提示
        UILabel *compatibilityLabel = [[UILabel alloc] init];
        compatibilityLabel.text = @"点击菜单需要 iOS 14.0+";
        compatibilityLabel.font = [UIFont systemFontOfSize:14];
        compatibilityLabel.textColor = [UIColor systemOrangeColor];
        compatibilityLabel.textAlignment = NSTextAlignmentCenter;
        [compatibilityLabel sizeToFit];
        compatibilityLabel.center = CGPointMake(self.view.center.x, 150);
        [self.view addSubview:compatibilityLabel];
    }
}

- (void)setupPreviewButtons {
    CGFloat startY = [EasyMenuCompatibility isButtonTapMenuSupported] ? 200 : 180;
    
    // 预览功能按钮
    UIButton *previewButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [previewButton setTitle:@"带预览的菜单" forState:UIControlStateNormal];
    [previewButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    previewButton.titleLabel.font = [UIFont systemFontOfSize:16];
    previewButton.backgroundColor = [UIColor systemPurpleColor];
    previewButton.layer.cornerRadius = 8;
    previewButton.frame = CGRectMake(0, 0, 180, 44);
    previewButton.center = CGPointMake(self.view.center.x, startY);
    [self.view addSubview:previewButton];
    
    // 创建带预览功能的配置
    EasyMenuConfig *previewConfig = [EasyMenuConfig configWithTitle:@"预览菜单" 
                                                               items:@[
        [EasyMenuItem itemWithTitle:@"查看详情"
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"eye"]
                            handler:^{
            NSLog(@"查看详情 - 直接操作");
        } previewProvider:^UIViewController *{
            return [[PreviewViewController alloc] initWithTitle:@"预览内容" content:@"这是一个预览视图\n长按可以查看预览\n用力按压会跳转到详情页面"];
        } commitHandler:^(UIViewController *previewViewController) {
            // 使用导航控制器包装预览视图控制器
            UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:previewViewController];
            navController.modalPresentationStyle = UIModalPresentationFormSheet;
            
            // 使用dispatch_async确保在下一个runloop中执行present
            dispatch_async(dispatch_get_main_queue(), ^{
                UIViewController *topVC = [self topViewController];
                if (topVC && !topVC.presentedViewController) {
                    [topVC presentViewController:navController animated:YES completion:nil];
                }
            });
        }],
        [EasyMenuItem itemWithTitle:@"编辑" image:[EasyMenuCompatibility safeSystemImageNamed:@"pencil"] handler:^{
            NSLog(@"编辑操作");
        }],
        [EasyMenuItem itemWithTitle:@"删除" image:[EasyMenuCompatibility safeSystemImageNamed:@"trash"] handler:^{
            NSLog(@"删除操作");
        }]
    ]];
    [previewButton em_addMenuWithConfig:previewConfig];
    
    // 添加预览提示标签
    UILabel *previewHintLabel = [[UILabel alloc] init];
    previewHintLabel.text = @"🔍 长按预览，用力按压跳转";
    previewHintLabel.font = [UIFont systemFontOfSize:12];
    previewHintLabel.textColor = [UIColor systemGrayColor];
    previewHintLabel.textAlignment = NSTextAlignmentCenter;
    [previewHintLabel sizeToFit];
    previewHintLabel.center = CGPointMake(self.view.center.x, startY + 25);
    [self.view addSubview:previewHintLabel];
}

- (void)setupStyledMenuButton {
    CGFloat startY = [EasyMenuCompatibility isButtonTapMenuSupported] ? 270 : 250;
    
    // 样式化菜单按钮
    UIButton *styledButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [styledButton setTitle:@"样式化菜单" forState:UIControlStateNormal];
    [styledButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    styledButton.titleLabel.font = [UIFont systemFontOfSize:16];
    styledButton.backgroundColor = [UIColor systemOrangeColor];
    styledButton.layer.cornerRadius = 8;
    styledButton.frame = CGRectMake(0, 0, 180, 44);
    styledButton.center = CGPointMake(self.view.center.x, startY);
    [self.view addSubview:styledButton];
    
    // 创建各种样式的菜单项
    NSMutableArray<EasyMenuItem *> *styledItems = [NSMutableArray array];
    
    // 普通菜单项
    [styledItems addObject:[EasyMenuItem itemWithTitle:@"普通项目" 
                                                 image:[EasyMenuCompatibility safeSystemImageNamed:@"circle"] 
                                               handler:^{ NSLog(@"普通项目"); }]];
    
    // 选中状态的菜单项
    if (@available(iOS 13.0, *)) {
        EasyMenuItem *checkedItem = [EasyMenuItem itemWithTitle:@"已选中项目" 
                                                          image:[EasyMenuCompatibility safeSystemImageNamed:@"checkmark.circle.fill"] 
                                                        handler:^{ NSLog(@"已选中项目"); } 
                                                          state:UIMenuElementStateOn 
                                                     attributes:0];
        [styledItems addObject:checkedItem];
        
        // 禁用状态的菜单项
        EasyMenuItem *disabledItem = [EasyMenuItem itemWithTitle:@"禁用项目" 
                                                           image:[EasyMenuCompatibility safeSystemImageNamed:@"xmark.circle"] 
                                                         handler:^{ NSLog(@"这不应该被调用"); } 
                                                           state:UIMenuElementStateOff 
                                                      attributes:UIMenuElementAttributesDisabled];
        [styledItems addObject:disabledItem];
        
        // 破坏性操作菜单项
        EasyMenuItem *destructiveItem = [EasyMenuItem itemWithTitle:@"删除所有" 
                                                              image:[EasyMenuCompatibility safeSystemImageNamed:@"trash.fill"] 
                                                            handler:^{ NSLog(@"删除所有 - 破坏性操作"); } 
                                                              state:UIMenuElementStateOff 
                                                         attributes:UIMenuElementAttributesDestructive];
        [styledItems addObject:destructiveItem];
    }
    
    EasyMenuConfig *styledConfig = [EasyMenuConfig configWithTitle:@"样式菜单" items:styledItems];
    [styledButton em_addMenuWithConfig:styledConfig];
    
    // 添加样式提示标签
    UILabel *styledHintLabel = [[UILabel alloc] init];
    styledHintLabel.text = @"🎨 各种菜单样式和状态";
    styledHintLabel.font = [UIFont systemFontOfSize:12];
    styledHintLabel.textColor = [UIColor systemGrayColor];
    styledHintLabel.textAlignment = NSTextAlignmentCenter;
    [styledHintLabel sizeToFit];
    styledHintLabel.center = CGPointMake(self.view.center.x, startY + 25);
    [self.view addSubview:styledHintLabel];
}

- (void)setupSelectDemo{
    UIButton *envButton = [UIButton buttonWithType:UIButtonTypeSystem];
    [envButton setTitle:@"选择环境" forState:UIControlStateNormal];
    [envButton setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    envButton.titleLabel.font = [UIFont systemFontOfSize:16];
    envButton.backgroundColor = [UIColor systemOrangeColor];
    envButton.layer.cornerRadius = 8;
    envButton.frame = CGRectMake(0, 0, 180, 44);
    envButton.center = CGPointMake(self.view.center.x, 350);
    [self.view addSubview:envButton];

    NSArray *envArr = @[@"PRD",@"STG1",@"STG2",@"STG3",@"DEV"];
    NSString *defaultEnv = @"DEV";
    [envButton showSelectMenuWithTitle:@"选择环境" options:envArr defaultValue:defaultEnv handler:^(NSInteger index, NSString * _Nonnull selectValue) {
        NSLog(@"%ld - %@",index,selectValue);
    }];
    
}



- (void)setupTableView {
    // UITableView 示例 (动态菜单)
    CGFloat tableViewY = [EasyMenuCompatibility isButtonTapMenuSupported] ? 420 : 400;
    self.tableView = [[UITableView alloc] initWithFrame:CGRectMake(20, tableViewY, self.view.bounds.size.width - 40, 300) style:UITableViewStylePlain];
    self.tableView.dataSource = self;
    self.tableView.delegate = self;
    self.tableView.layer.cornerRadius = 8;
    [self.tableView registerClass:[UITableViewCell class] forCellReuseIdentifier:@"cell"];
    [self.view addSubview:self.tableView];
    
    // 为整个 tableView 添加动态菜单
    [self.tableView em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *view) {
        // 这里可以根据当前上下文返回不同的菜单
        return [EasyMenuConfig configWithTitle:@"表格菜单" items:@[
            [EasyMenuItem itemWithTitle:@"刷新数据" image:[EasyMenuCompatibility safeSystemImageNamed:@"arrow.clockwise"] handler:^{
                NSLog(@"刷新表格数据");
            }],
            [EasyMenuItem itemWithTitle:@"添加项目" image:[EasyMenuCompatibility safeSystemImageNamed:@"plus"] handler:^{
                NSLog(@"添加新项目");
            }]
        ]];
    }];
}

#pragma mark - Helper Methods

- (UIViewController *)topViewController {
    UIViewController *topVC = self;
    while (topVC.presentedViewController) {
        topVC = topVC.presentedViewController;
    }
    return topVC;
}

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    cell.textLabel.text = self.dataSource[indexPath.row];
    
    // 为每个单元格添加带预览功能的上下文菜单
    [cell em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *view) {
        NSString *itemText = self.dataSource[indexPath.row];
        
        // 创建预览视图控制器
        PreviewViewController *previewVC = [[PreviewViewController alloc] 
                                          initWithTitle:[NSString stringWithFormat:@"预览: %@", itemText]
                                                content:[NSString stringWithFormat:@"这是 %@ 的详细内容\n\n可以在这里查看更多信息", itemText]];
        
        NSMutableArray<EasyMenuItem *> *items = [NSMutableArray array];
        
        // 带预览功能的查看项目
        EasyMenuItem *viewItem = [EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"查看 %@", itemText]
                                                       image:[EasyMenuCompatibility safeSystemImageNamed:@"eye"] 
                                                     handler:^{
            NSLog(@"查看项目: %@", itemText);
        } previewProvider:^UIViewController *{
            return previewVC;
        } commitHandler:^(UIViewController *previewViewController) {
            // 使用导航控制器包装预览视图控制器
            UINavigationController *navController = [[UINavigationController alloc] initWithRootViewController:previewViewController];
            navController.modalPresentationStyle = UIModalPresentationFormSheet;
            
            // 使用dispatch_async确保在下一个runloop中执行present
            dispatch_async(dispatch_get_main_queue(), ^{
                UIViewController *topVC = [self topViewController];
                if (topVC && !topVC.presentedViewController) {
                    [topVC presentViewController:navController animated:YES completion:nil];
                }
            });
        }];
        [items addObject:viewItem];
        
        // 编辑项目
        [items addObject:[EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"编辑 %@", itemText] 
                                               image:[EasyMenuCompatibility safeSystemImageNamed:@"pencil"] 
                                             handler:^{
            NSLog(@"编辑项目: %@", itemText);
        }]];
        
        // 删除项目（破坏性操作）
        if (@available(iOS 13.0, *)) {
            EasyMenuItem *deleteItem = [EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"删除 %@", itemText] 
                                                             image:[EasyMenuCompatibility safeSystemImageNamed:@"trash"] 
                                                           handler:^{
                NSLog(@"删除项目: %@", itemText);
            } state:UIMenuElementStateOff attributes:UIMenuElementAttributesDestructive];
            [items addObject:deleteItem];
        }
        
        // 更多选项子菜单
        [items addObject:[EasyMenuItem subMenuWithTitle:@"更多选项" 
                                                  image:[EasyMenuCompatibility safeSystemImageNamed:@"ellipsis"] 
                                               children:@[
            [EasyMenuItem itemWithTitle:@"标记为重要" image:nil handler:^{
                NSLog(@"标记 %@ 为重要", itemText);
            }],
            [EasyMenuItem itemWithTitle:@"移动到顶部" image:nil handler:^{
                NSLog(@"移动 %@ 到顶部", itemText);
            }]
        ]]];
        
        return [EasyMenuConfig configWithTitle:nil items:items];
    }];
    
    return cell;
}

@end
