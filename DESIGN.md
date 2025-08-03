# EasyMenu 设计方案

本文档旨在为 iOS (Objective-C) 的 `UIMenu` 和 `UIContextMenuInteraction` 设计一个封装方案，创建一个简单、易于集成的上下文菜单组件。

## 1. 架构设计

### 1.1 核心思想

通过 `UIView` 的 `Category` 扩展，为所有视图提供一个简单的方法来绑定上下文菜单。利用一个管理类来处理 `UIContextMenuInteractionDelegate` 的复杂逻辑，并使用配置类来定义菜单的内容和行为。

### 1.2 组件职责

- **`UIView+EasyMenu` (Category)**

  - **职责**: 作为公共 API 的入口，为 `UIView` 及其子类提供绑定菜单的功能。
  - **核心方法**: `em_addMenuWithConfig:`, `em_addMenuWithDynamicProvider:`。
  - **实现细节**: 内部通过关联对象（`objc_setAssociatedObject`）将一个 `EasyMenuManager` 实例与 `UIView` 绑定，确保每个视图都有独立的菜单管理器。

- **`EasyMenuManager`**

  - **职责**: 核心逻辑控制器，遵循 `UIContextMenuInteractionDelegate` 协议。
  - **功能**:
    1.  接收来自 `UIView+EasyMenu` 的配置（`EasyMenuConfig`）或动态配置提供者（`DynamicMenuProvider` block）。
    2.  创建并持有一个 `UIContextMenuInteraction` 实例，并将其添加到目标 `UIView` 上。
    3.  实现 `contextMenuInteraction:configurationForMenuAtLocation:` 方法，根据配置动态构建 `UIMenu`。
    4.  将 `EasyMenuItem` 转换为 `UIAction` 和 `UIMenu`。
    5.  处理用户的点击事件，并执行 `EasyMenuItem` 中定义的 `handler`。

- **`EasyMenuConfig`**

  - **职责**: 静态菜单的配置模型。
  - **属性**:
    - `title` (NSString): 菜单的顶级标题。
    - `image` (UIImage): 菜单的顶级图标。
    - `items` (NSArray<EasyMenuItem \*>): 菜单项列表。
  - **用途**: 用于定义一次性、内容固定的菜单。

- **`EasyMenuItem`**
  - **职责**: 单个菜单项的数据模型，支持嵌套以创建子菜单。
  - **属性**:
    - `title` (NSString): 菜单项标题。
    - `image` (UIImage): 菜单项图标。
    - `handler` (void (^)(void)): 点击事件的回调。
    - `children` (NSArray<EasyMenuItem \*>): 子菜单项列表。如果 `children` 不为空，则该项表现为一个子菜单的入口。

## 2. 关键头文件定义

### 2.1 `EasyMenuItem.h`

```objc
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(13.0))
@interface EasyMenuItem : NSObject

@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, strong, readonly, nullable) UIImage *image;
@property (nonatomic, copy, readonly, nullable) void (^handler)(void);
@property (nonatomic, copy, readonly, nullable) NSArray<EasyMenuItem *> *children;

+ (instancetype)itemWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                      handler:(nullable void (^)(void))handler;

+ (instancetype)subMenuWithTitle:(NSString *)title
                           image:(nullable UIImage *)image
                        children:(NSArray<EasyMenuItem *> *)children;

@end

NS_ASSUME_NONNULL_END
```

### 2.2 `EasyMenuConfig.h`

```objc
#import <Foundation/Foundation.h>
#import "EasyMenuItem.h"

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(13.0))
@interface EasyMenuConfig : NSObject

@property (nonatomic, copy, readonly, nullable) NSString *title;
@property (nonatomic, copy, readonly) NSArray<EasyMenuItem *> *items;

+ (instancetype)configWithTitle:(nullable NSString *)title items:(NSArray<EasyMenuItem *> *)items;

@end

NS_ASSUME_NONNULL_END
```

### 2.3 `UIView+EasyMenu.h`

```objc
#import <UIKit/UIKit.h>

@class EasyMenuConfig;

NS_ASSUME_NONNULL_BEGIN

// 动态菜单提供者 Block
// @param view 触发菜单的视图
// @return 返回一个 EasyMenuConfig 实例，如果返回 nil 则不显示菜单
typedef EasyMenuConfig * _Nullable (^DynamicMenuProvider)(__kindof UIView *view);

API_AVAILABLE(ios(13.0))
@interface UIView (EasyMenu)

// 绑定一个静态配置的菜单
- (void)em_addMenuWithConfig:(EasyMenuConfig *)config;

// 绑定一个动态生成的菜单
// 这个 block 会在每次菜单即将显示时调用
- (void)em_addMenuWithDynamicProvider:(DynamicMenuProvider)provider;

// 移除菜单
- (void)em_removeMenu;

@end

NS_ASSUME_NONNULL_END
```

## 3. API 使用示例

### 3.1 静态菜单示例

为一个 `UIButton` 添加一个固定的菜单。

```objc
#import "UIView+EasyMenu.h"

// ...

- (void)viewDidLoad {
    [super viewDidLoad];

    UIButton *button = [UIButton buttonWithType:UIButtonTypeSystem];
    [button setTitle:@"Show Menu" forState:UIControlStateNormal];

    EasyMenuItem *item1 = [EasyMenuItem itemWithTitle:@"Action 1" image:nil handler:^{
        NSLog(@"Action 1 triggered");
    }];

    EasyMenuItem *item2 = [EasyMenuItem itemWithTitle:@"Action 2" image:nil handler:^{
        NSLog(@"Action 2 triggered");
    }];

    EasyMenuItem *subMenu = [EasyMenuItem subMenuWithTitle:@"More Actions" image:nil children:@[
        [EasyMenuItem itemWithTitle:@"Sub Action 1" image:nil handler:^{
            NSLog(@"Sub Action 1 triggered");
        }]
    ]];

    EasyMenuConfig *config = [EasyMenuConfig configWithTitle:@"My Menu" items:@[item1, item2, subMenu]];

    [button em_addMenuWithConfig:config];

    // ...
}
```

### 3.2 动态菜单示例 (UITableView)

在 `UITableViewCell` 上根据 `indexPath` 显示不同的菜单。

```objc
#import "UIView+EasyMenu.h"

// ...

- (UITableViewCell *)tableView:(UITableView *)tableView cellForRowAtIndexPath:(NSIndexPath *)indexPath {
    UITableViewCell *cell = [tableView dequeueReusableCellWithIdentifier:@"MyCell" forIndexPath:indexPath];

    // 移除旧的菜单，以防 cell 复用
    [cell.contentView em_removeMenu];

    // 动态提供菜单
    [cell.contentView em_addMenuWithDynamicProvider:^EasyMenuConfig * _Nullable(__kindof UIView * _Nonnull view) {

        EasyMenuItem *item = [EasyMenuItem itemWithTitle:[NSString stringWithFormat:@"Action for row %ld", (long)indexPath.row]
                                                   image:nil
                                                 handler:^{
            NSLog(@"Tapped on row %ld", (long)indexPath.row);
        }];

        return [EasyMenuConfig configWithTitle:@"Dynamic Menu" items:@[item]];
    }];

    return cell;
}
```

## 4. 兼容性

该组件仅支持 **iOS 13.0** 及以上版本。所有相关的类和方法都将使用 `@available(iOS 13.0, *)` 进行标记。
