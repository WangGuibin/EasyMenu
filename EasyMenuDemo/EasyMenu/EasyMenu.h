//
//  EasyMenu.h
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//  主入口头文件
//

#import <UIKit/UIKit.h>

//! Project version number for EasyMenu.
FOUNDATION_EXPORT double EasyMenuVersionNumber;

//! Project version string for EasyMenu.
FOUNDATION_EXPORT const unsigned char EasyMenuVersionString[];

// 核心类
#import "EasyMenuConfig.h"
#import "EasyMenuItem.h"
#import "EasyMenuManager.h"
#import "EasyMenuCompatibility.h"

// 扩展类别
#import "UIView+EasyMenu.h"
#import "UIButton+EasyMenu.h"
#import "UITableView+EasyMenu.h"

NS_ASSUME_NONNULL_BEGIN

/**
 * EasyMenu - 简单易用的上下文菜单框架
 * 
 * 主要特性:
 * - 支持 iOS 13.0+ 的 UIContextMenu
 * - 简单的 API 设计
 * - 支持静态和动态菜单配置
 * - 支持嵌套子菜单
 * - 针对 UIButton 和 UITableView 的便捷扩展
 * 
 * 基本用法:
 * 1. 静态菜单: [view em_addMenuWithConfig:config]
 * 2. 动态菜单: [view em_addMenuWithDynamicProvider:provider]
 * 3. 移除菜单: [view em_removeMenu]
 * 
 * 兼容性: 需要 iOS 13.0 或更高版本
 */

NS_ASSUME_NONNULL_END