#import "EasyMenuConfig.h"

@implementation EasyMenuConfig

+ (instancetype)configWithTitle:(nullable NSString *)title items:(NSArray<EasyMenuItem *> *)items {
    return [self configWithTitle:title items:items triggerMode:EasyMenuTriggerModeLongPress];
}

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                     triggerMode:(EasyMenuTriggerMode)triggerMode {
    EasyMenuConfig *config = [[EasyMenuConfig alloc] init];
    config->_title = [title copy];
    config->_items = [items copy];
    config->_triggerMode = triggerMode;
    return config;
}

@end