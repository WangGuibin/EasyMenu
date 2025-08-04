#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "EasyMenuItem.h"

NS_ASSUME_NONNULL_BEGIN

/**
 * 菜单触发模式
 */
typedef NS_ENUM(NSInteger, EasyMenuTriggerMode) {
    EasyMenuTriggerModeLongPress = 0,  // 长按触发（默认，兼容所有版本）
    EasyMenuTriggerModeTap = 1,        // 点击触发（需要 iOS 14.0+）
};

/**
 * 预览提供者 Block
 * @return 返回用于预览的视图控制器，如果返回 nil 则不显示预览
 */
typedef UIViewController * _Nullable (^EasyMenuPreviewProvider)(void);

/**
 * 预览动作处理器 Block
 * 当用户在预览状态下用力按下时执行
 */
typedef void (^EasyMenuPreviewActionHandler)(void);

API_AVAILABLE(ios(13.0))
@interface EasyMenuConfig : NSObject

@property (nonatomic, copy, readonly, nullable) NSString *title;
@property (nonatomic, copy, readonly) NSArray<EasyMenuItem *> *items;
@property (nonatomic, assign, readonly) EasyMenuTriggerMode triggerMode;

// 预览功能相关属性（iOS 13.0+）
@property (nonatomic, copy, readonly, nullable) EasyMenuPreviewProvider previewProvider;
@property (nonatomic, copy, readonly, nullable) EasyMenuPreviewActionHandler previewActionHandler;

+ (instancetype)configWithTitle:(nullable NSString *)title items:(NSArray<EasyMenuItem *> *)items;

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                     triggerMode:(EasyMenuTriggerMode)triggerMode;

// 支持预览功能的配置方法
+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                 previewProvider:(nullable EasyMenuPreviewProvider)previewProvider;

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                 previewProvider:(nullable EasyMenuPreviewProvider)previewProvider
           previewActionHandler:(nullable EasyMenuPreviewActionHandler)previewActionHandler;

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                     triggerMode:(EasyMenuTriggerMode)triggerMode
                 previewProvider:(nullable EasyMenuPreviewProvider)previewProvider
           previewActionHandler:(nullable EasyMenuPreviewActionHandler)previewActionHandler;

@end

NS_ASSUME_NONNULL_END