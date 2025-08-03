#import "EasyMenuItem.h"

@implementation EasyMenuItem

+ (instancetype)itemWithTitle:(NSString *)title image:(nullable UIImage *)image handler:(nullable void (^)(void))handler {
    EasyMenuItem *item = [[EasyMenuItem alloc] init];
    item->_title = [title copy];
    item->_image = image;
    item->_handler = [handler copy];
    return item;
}

+ (instancetype)subMenuWithTitle:(NSString *)title image:(nullable UIImage *)image children:(NSArray<EasyMenuItem *> *)children {
    EasyMenuItem *item = [[EasyMenuItem alloc] init];
    item->_title = [title copy];
    item->_image = image;
    // 子菜单项没有 handler
    item->_handler = nil;
    item->_children = [children copy];
    return item;
}

@end