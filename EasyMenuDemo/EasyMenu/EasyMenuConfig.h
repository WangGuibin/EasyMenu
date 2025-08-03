#import <Foundation/Foundation.h>
#import "EasyMenuItem.h"

NS_ASSUME_NONNULL_BEGIN

/**
 * 菜单触发模式
 */
typedef NS_ENUM(NSInteger, EasyMenuTriggerMode) {
    EasyMenuTriggerModeLongPress = 0,  // 长按触发（默认，兼容所有版本）
    EasyMenuTriggerModeTap = 1,        // 点击触发（需要 iOS 14.0+）
};

API_AVAILABLE(ios(13.0))
@interface EasyMenuConfig : NSObject

@property (nonatomic, copy, readonly, nullable) NSString *title;
@property (nonatomic, copy, readonly) NSArray<EasyMenuItem *> *items;
@property (nonatomic, assign, readonly) EasyMenuTriggerMode triggerMode;

+ (instancetype)configWithTitle:(nullable NSString *)title items:(NSArray<EasyMenuItem *> *)items;

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                     triggerMode:(EasyMenuTriggerMode)triggerMode;

@end

NS_ASSUME_NONNULL_END