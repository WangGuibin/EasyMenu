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