# EasyMenu

[![Platform](https://img.shields.io/badge/platform-iOS-blue.svg)](https://www.apple.com/ios/)
[![Language](https://img.shields.io/badge/language-Objective--C-orange.svg)](https://developer.apple.com/documentation/objectivec)
[![License](https://img.shields.io/badge/license-MIT-green.svg)](https://opensource.org/licenses/MIT)

`EasyMenu` 是一个基于 `UIMenu` 和 `UIContextMenuInteraction` 的轻量级封装，旨在为任何 `UIView` 提供一个极其简单、易于集成的上下文菜单（长按菜单）。

## 简介

在 iOS 13 之后，苹果引入了 `UIMenu`，它提供了一种现代化的方式来展示上下文菜单。然而，直接使用 `UIContextMenuInteraction` 和其代理方法相对繁琐，尤其是在需要为多个视图或动态内容（如 `UITableViewCell`）提供菜单时。

`EasyMenu` 的诞生就是为了解决这个问题。它通过 `UIView` 的 Category 扩展，提供简洁的 API，让你只需几行代码就能为任何视图添加功能强大的静态或动态菜单，同时自动处理了所有底层的代理和生命周期管理。



##  战损

```bash
Total cost:            $4.13
Total duration (API):  43m 17.0s
Total duration (wall): 1h 6m 14.6s
Total code changes:    1381 lines added, 190 lines removed
Usage by model:
    claude-3-5-haiku:  8.6k input, 709 output, 0 cache read, 0 cache write
       claude-sonnet:  365 input, 51.5k output, 7.8m cache read, 271.5k cache write
```



## 特性

- **简洁 API**: 使用配置类 `EasyMenuConfig` 和 `EasyMenuItem`，以声明式的方式构建菜单
- **静态与动态**: 支持一次性配置的静态菜单和根据上下文动态生成的菜单
- **自动管理**: 无需手动处理 `UIContextMenuInteraction` 的创建、添加和代理设置
- **轻量级**: 无任何第三方依赖，仅包含几个核心文件，易于集成
- **子菜单支持**: 轻松创建包含层级关系的子菜单
- **系统兼容性**: 内置 iOS 版本检查，安全处理系统图标兼容性
- **便捷扩展**: 针对 UIButton 和 UITableView 提供专门的便捷方法

## 要求

- iOS 13.0+
- Xcode 11.0+

## 安装

将 `EasyMenu` 文件夹下的所有 `.h` 和 `.m` 文件拖入你的 Xcode 项目中：

- `EasyMenuItem.h/m`
- `EasyMenuConfig.h/m`
- `EasyMenuManager.h/m`
- `EasyMenuCompatibility.h/m`
- `UIView+EasyMenu.h/m`
- `UIButton+EasyMenu.h/m`
- `UITableView+EasyMenu.h/m`

在需要使用的地方，导入主头文件：
```objc
pod 'EasyMenu'
#import "EasyMenu.h"
```

## 核心 API

### 基础方法

```objc
// 为视图添加静态菜单
- (void)em_addMenuWithConfig:(EasyMenuConfig *)config;

// 为视图添加动态菜单
- (void)em_addMenuWithDynamicProvider:(DynamicMenuProvider)provider;

// 移除菜单
- (void)em_removeMenu;
```

### UIButton 扩展

```objc
// 添加常用菜单（复制、分享、自定义操作）
- (void)em_addCommonMenuWithCopyText:(nullable NSString *)copyText
                         shareObject:(nullable id)shareObject
                       customActions:(nullable NSArray<EasyMenuItem *> *)customActions;
```

### UITableView 扩展

```objc
// 为表格启用上下文菜单
- (void)em_enableContextMenuWithEditHandler:(nullable void(^)(NSIndexPath *indexPath))editHandler
                              deleteHandler:(nullable void(^)(NSIndexPath *indexPath))deleteHandler
                               shareHandler:(nullable void(^)(NSIndexPath *indexPath, id data))shareHandler;
```

## 使用示例

### 示例 1: 基础按钮菜单

```objc
#import "EasyMenu.h"

- (void)setupBasicButton {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"长按显示菜单" forState:UIControlStateNormal];
    [self.view addSubview:button];
    
    EasyMenuConfig *config = [EasyMenuConfig configWithTitle:@"操作菜单" items:@[
        [EasyMenuItem itemWithTitle:@"复制" 
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"doc.on.doc"] 
                            handler:^{
            NSLog(@"复制操作");
        }],
        [EasyMenuItem itemWithTitle:@"分享" 
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"square.and.arrow.up"] 
                            handler:^{
            NSLog(@"分享操作");
        }],
        [EasyMenuItem itemWithTitle:@"删除" 
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"trash"] 
                            handler:^{
            NSLog(@"删除操作");
        }]
    ]];
    
    [button em_addMenuWithConfig:config];
}
```

### 示例 2: 使用便捷方法

```objc
- (void)setupAdvancedButton {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"高级菜单按钮" forState:UIControlStateNormal];
    [self.view addSubview:button];
    
    // 使用便捷方法
    [button em_addCommonMenuWithCopyText:@"复制的文本内容" 
                             shareObject:@"分享的内容" 
                           customActions:@[
        [EasyMenuItem itemWithTitle:@"自定义操作" 
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"star"] 
                            handler:^{
            NSLog(@"执行自定义操作");
        }]
    ]];
}
```

### 示例 3: 表格视图菜单

```objc
- (void)setupTableView {
    UITableView *tableView = [[UITableView alloc] initWithFrame:self.view.bounds];
    tableView.dataSource = self;
    [self.view addSubview:tableView];
    
    // 为表格启用上下文菜单
    [tableView em_enableContextMenuWithEditHandler:^(NSIndexPath *indexPath) {
        NSLog(@"编辑第 %ld 行", (long)indexPath.row);
        // 实现编辑逻辑
    } deleteHandler:^(NSIndexPath *indexPath) {
        NSLog(@"删除第 %ld 行", (long)indexPath.row);
        // 实现删除逻辑
    } shareHandler:^(NSIndexPath *indexPath, id data) {
        NSLog(@"分享第 %ld 行", (long)indexPath.row);
        // 实现分享逻辑
    }];
}
```

### 示例 4: 动态菜单

```objc
- (void)setupDynamicMenu {
    UIView *view = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 200, 100)];
    [self.view addSubview:view];
    
    [view em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView *targetView) {
        // 根据当前状态动态生成菜单
        NSDate *now = [NSDate date];
        NSString *timeString = [NSDateFormatter localizedStringFromDate:now 
                                                              dateStyle:NSDateFormatterNoStyle 
                                                              timeStyle:NSDateFormatterMediumStyle];
        
        return [EasyMenuConfig configWithTitle:@"动态菜单" items:@[
            [EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"当前时间: %@", timeString] 
                                  image:nil 
                                handler:^{
                NSLog(@"显示时间信息");
            }]
        ]];
    }];
}
```

### 示例 5: 嵌套子菜单

```objc
- (void)setupNestedMenu {
    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"嵌套菜单" forState:UIControlStateNormal];
    [self.view addSubview:button];
    
    EasyMenuConfig *config = [EasyMenuConfig configWithTitle:@"主菜单" items:@[
        [EasyMenuItem itemWithTitle:@"主要操作" 
                              image:[EasyMenuCompatibility safeSystemImageNamed:@"star"] 
                            handler:^{
            NSLog(@"主要操作");
        }],
        [EasyMenuItem subMenuWithTitle:@"更多选项" 
                                 image:[EasyMenuCompatibility safeSystemImageNamed:@"ellipsis"] 
                              children:@[
            [EasyMenuItem itemWithTitle:@"子操作 1" image:nil handler:^{
                NSLog(@"子操作 1");
            }],
            [EasyMenuItem itemWithTitle:@"子操作 2" image:nil handler:^{
                NSLog(@"子操作 2");
            }],
            [EasyMenuItem subMenuWithTitle:@"深层菜单" 
                                     image:nil 
                                  children:@[
                [EasyMenuItem itemWithTitle:@"深层操作" image:nil handler:^{
                    NSLog(@"深层操作");
                }]
            ]]
        ]]
    ]];
    
    [button em_addMenuWithConfig:config];
}
```

## 兼容性检查

EasyMenu 内置了兼容性检查工具：

```objc
// 检查系统是否支持 EasyMenu
BOOL isSupported = [EasyMenuCompatibility isEasyMenuSupported];

// 获取系统版本信息
NSString *version = [EasyMenuCompatibility systemVersionInfo];

// 安全创建系统图标
UIImage *icon = [EasyMenuCompatibility safeSystemImageNamed:@"star"];

// 运行完整的兼容性测试
[EasyMenuDemo runCompatibilityTest];
```

## 最佳实践

1. **兼容性**: 使用 `EasyMenuCompatibility` 工具类安全创建系统图标
2. **内存管理**: EasyMenu 自动管理内存，无需手动处理
3. **性能**: 动态菜单的 provider block 应避免耗时操作
4. **用户体验**: 为菜单项提供合适的图标和描述性标题

## 常见问题

**Q: 在 iOS 12 或更早版本上会发生什么？**
A: EasyMenu 会自动检测系统版本，在不支持的系统上不会添加菜单，并在控制台输出提示信息。

**Q: 如何移除已添加的菜单？**
A: 调用 `[view em_removeMenu]` 即可。

**Q: 动态菜单的性能如何？**
A: 动态 provider block 只在菜单即将显示时调用，性能影响很小。但建议避免在 block 中执行耗时操作。

## 更新日志

- **v2.0.0**: 
  - 重构 API，简化使用方式
  
  - 添加 UIButton 和 UITableView 便捷扩展
  
  - 增强系统兼容性检查
  
  - 修复 actionProvider 返回类型错误
  
    

## 许可证

MIT License. 详见 LICENSE 文件。
