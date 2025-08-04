#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

API_AVAILABLE(ios(13.0))
@interface EasyMenuItem : NSObject

@property (nonatomic, copy, readonly) NSString *title;
@property (nonatomic, strong, readonly, nullable) UIImage *image;
@property (nonatomic, copy, readonly, nullable) void (^handler)(void);
@property (nonatomic, copy, readonly, nullable) NSArray<EasyMenuItem *> *children;

// 预览功能支持 (iOS 13.0+)
@property (nonatomic, copy, nullable) UIViewController * (^previewProvider)(void);
@property (nonatomic, copy, nullable) void (^commitHandler)(UIViewController *previewViewController);

// UIAction 样式和状态控制 (iOS 13.0+)  
@property (nonatomic, assign) UIMenuElementState state API_AVAILABLE(ios(13.0));
@property (nonatomic, assign) UIMenuElementAttributes attributes API_AVAILABLE(ios(13.0));

// 基础初始化方法
+ (instancetype)itemWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                      handler:(nullable void (^)(void))handler;

+ (instancetype)subMenuWithTitle:(NSString *)title
                           image:(nullable UIImage *)image
                        children:(NSArray<EasyMenuItem *> *)children;

// 带预览功能的初始化方法
+ (instancetype)itemWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                      handler:(nullable void (^)(void))handler
              previewProvider:(nullable UIViewController * (^)(void))previewProvider;

+ (instancetype)itemWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                      handler:(nullable void (^)(void))handler
              previewProvider:(nullable UIViewController * (^)(void))previewProvider
                commitHandler:(nullable void (^)(UIViewController *))commitHandler;

// 带样式控制的初始化方法
+ (instancetype)itemWithTitle:(NSString *)title
                        image:(nullable UIImage *)image
                      handler:(nullable void (^)(void))handler
                        state:(UIMenuElementState)state
                   attributes:(UIMenuElementAttributes)attributes API_AVAILABLE(ios(13.0));

@end

NS_ASSUME_NONNULL_END