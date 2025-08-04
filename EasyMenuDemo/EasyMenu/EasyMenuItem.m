#import "EasyMenuItem.h"

@implementation EasyMenuItem

+ (instancetype)itemWithTitle:(NSString *)title image:(nullable UIImage *)image handler:(nullable void (^)(void))handler {
    EasyMenuItem *item = [[EasyMenuItem alloc] init];
    item->_title = [title copy];
    item->_image = image;
    item->_handler = [handler copy];
    // 设置默认状态和属性
    if (@available(iOS 13.0, *)) {
        item->_state = UIMenuElementStateOff;
        item->_attributes = 0; // 无特殊属性
    }
    return item;
}

+ (instancetype)subMenuWithTitle:(NSString *)title image:(nullable UIImage *)image children:(NSArray<EasyMenuItem *> *)children {
    EasyMenuItem *item = [[EasyMenuItem alloc] init];
    item->_title = [title copy];
    item->_image = image;
    // 子菜单项没有 handler
    item->_handler = nil;
    item->_children = [children copy];
    // 设置默认状态和属性
    if (@available(iOS 13.0, *)) {
        item->_state = UIMenuElementStateOff;
        item->_attributes = 0; // 无特殊属性
    }
    return item;
}

+ (instancetype)itemWithTitle:(NSString *)title 
                        image:(nullable UIImage *)image 
                      handler:(nullable void (^)(void))handler 
              previewProvider:(nullable UIViewController * (^)(void))previewProvider {
    EasyMenuItem *item = [self itemWithTitle:title image:image handler:handler];
    item.previewProvider = previewProvider;
    return item;
}

+ (instancetype)itemWithTitle:(NSString *)title 
                        image:(nullable UIImage *)image 
                      handler:(nullable void (^)(void))handler 
              previewProvider:(nullable UIViewController * (^)(void))previewProvider 
                commitHandler:(nullable void (^)(UIViewController *))commitHandler {
    EasyMenuItem *item = [self itemWithTitle:title image:image handler:handler];
    item.previewProvider = previewProvider;
    item.commitHandler = commitHandler;
    return item;
}

+ (instancetype)itemWithTitle:(NSString *)title 
                        image:(nullable UIImage *)image 
                      handler:(nullable void (^)(void))handler 
                        state:(UIMenuElementState)state 
                   attributes:(UIMenuElementAttributes)attributes API_AVAILABLE(ios(13.0)) {
    EasyMenuItem *item = [self itemWithTitle:title image:image handler:handler];
    if (@available(iOS 13.0, *)) {
        item->_state = state;
        item->_attributes = attributes;
    }
    return item;
}

@end