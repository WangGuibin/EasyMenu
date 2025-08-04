#import "EasyMenuConfig.h"

@implementation EasyMenuConfig

+ (instancetype)configWithTitle:(nullable NSString *)title items:(NSArray<EasyMenuItem *> *)items {
    return [self configWithTitle:title items:items triggerMode:EasyMenuTriggerModeLongPress];
}

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                     triggerMode:(EasyMenuTriggerMode)triggerMode {
    return [self configWithTitle:title 
                           items:items 
                     triggerMode:triggerMode 
                 previewProvider:nil 
           previewActionHandler:nil];
}

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                 previewProvider:(nullable EasyMenuPreviewProvider)previewProvider {
    return [self configWithTitle:title 
                           items:items 
                     triggerMode:EasyMenuTriggerModeLongPress 
                 previewProvider:previewProvider 
           previewActionHandler:nil];
}

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                 previewProvider:(nullable EasyMenuPreviewProvider)previewProvider
           previewActionHandler:(nullable EasyMenuPreviewActionHandler)previewActionHandler {
    return [self configWithTitle:title 
                           items:items 
                     triggerMode:EasyMenuTriggerModeLongPress 
                 previewProvider:previewProvider 
           previewActionHandler:previewActionHandler];
}

+ (instancetype)configWithTitle:(nullable NSString *)title 
                           items:(NSArray<EasyMenuItem *> *)items
                     triggerMode:(EasyMenuTriggerMode)triggerMode
                 previewProvider:(nullable EasyMenuPreviewProvider)previewProvider
           previewActionHandler:(nullable EasyMenuPreviewActionHandler)previewActionHandler {
    EasyMenuConfig *config = [[EasyMenuConfig alloc] init];
    config->_title = [title copy];
    config->_items = [items copy];
    config->_triggerMode = triggerMode;
    config->_previewProvider = [previewProvider copy];
    config->_previewActionHandler = [previewActionHandler copy];
    return config;
}

@end