#import "ViewController.h"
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
    self.dataSource = @[@"Item 1", @"Item 2", @"Item 3", @"Item 4", @"Item 5"];
    
    [self setupButton];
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
    longPressButton.center = CGPointMake(self.view.center.x, 120);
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
        tapButton.center = CGPointMake(self.view.center.x, 180);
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
        tapHintLabel.center = CGPointMake(self.view.center.x, 215);
        [self.view addSubview:tapHintLabel];
    } else {
        // 兼容性提示
        UILabel *compatibilityLabel = [[UILabel alloc] init];
        compatibilityLabel.text = @"点击菜单需要 iOS 14.0+";
        compatibilityLabel.font = [UIFont systemFontOfSize:14];
        compatibilityLabel.textColor = [UIColor systemOrangeColor];
        compatibilityLabel.textAlignment = NSTextAlignmentCenter;
        [compatibilityLabel sizeToFit];
        compatibilityLabel.center = CGPointMake(self.view.center.x, 180);
        [self.view addSubview:compatibilityLabel];
    }
}

- (void)setupTableView {
    // UITableView 示例 (动态菜单)
    CGFloat tableViewY = [EasyMenuCompatibility isButtonTapMenuSupported] ? 250 : 220;
    self.tableView = [[UITableView alloc] initWithFrame:CGRectMake(20, tableViewY, self.view.bounds.size.width - 40, 350) style:UITableViewStylePlain];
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

#pragma mark - UITableViewDataSource

- (NSInteger)tableView:(UITableView *)tableView numberOfRowsInSection:(NSInteger)section {
    return self.dataSource.count;
}

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"cell" forIndexPath:indexPath];
    cell.textLabel.text = self.dataSource[indexPath.row];
    
    // 为每个单元格添加独特的上下文菜单
    [cell em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *view) {
        NSString *itemText = self.dataSource[indexPath.row];
        return [EasyMenuConfig configWithTitle:nil items:@[
            [EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"编辑 %@", itemText] 
                                  image:[EasyMenuCompatibility safeSystemImageNamed:@"pencil"] 
                                handler:^{
                NSLog(@"编辑项目: %@", itemText);
            }],
            [EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"删除 %@", itemText] 
                                  image:[EasyMenuCompatibility safeSystemImageNamed:@"trash"] 
                                handler:^{
                NSLog(@"删除项目: %@", itemText);
            }],
            [EasyMenuItem subMenuWithTitle:@"更多选项" 
                                     image:[EasyMenuCompatibility safeSystemImageNamed:@"ellipsis"] 
                                  children:@[
                [EasyMenuItem itemWithTitle:@"标记为重要" image:nil handler:^{
                    NSLog(@"标记 %@ 为重要", itemText);
                }],
                [EasyMenuItem itemWithTitle:@"移动到顶部" image:nil handler:^{
                    NSLog(@"移动 %@ 到顶部", itemText);
                }]
            ]]
        ]];
    }];
    
    return cell;
}

@end
