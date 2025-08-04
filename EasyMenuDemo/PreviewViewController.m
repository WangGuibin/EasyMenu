#import "PreviewViewController.h"

@interface PreviewViewController ()

@property (nonatomic, strong) NSString *titleText;
@property (nonatomic, strong) NSString *contentText;

@end

@implementation PreviewViewController

- (instancetype)initWithTitle:(NSString *)title content:(NSString *)content {
    if (self = [super init]) {
        _titleText = title;
        _contentText = content;
    }
    return self;
}

- (void)viewDidLoad {
    [super viewDidLoad];
    
    self.view.backgroundColor = [UIColor systemBackgroundColor];
    
    // 添加导航栏和关闭按钮
    self.navigationItem.title = self.titleText;
    self.navigationItem.rightBarButtonItem = [[UIBarButtonItem alloc] initWithBarButtonSystemItem:UIBarButtonSystemItemDone 
                                                                                           target:self 
                                                                                           action:@selector(dismissViewController)];
    
    // 标题标签
    UILabel *titleLabel = [[UILabel alloc] init];
    titleLabel.text = self.titleText;
    titleLabel.font = [UIFont boldSystemFontOfSize:24];
    titleLabel.textAlignment = NSTextAlignmentCenter;
    titleLabel.numberOfLines = 0;
    [self.view addSubview:titleLabel];
    
    // 内容标签
    UILabel *contentLabel = [[UILabel alloc] init];
    contentLabel.text = self.contentText;
    contentLabel.font = [UIFont systemFontOfSize:16];
    contentLabel.textAlignment = NSTextAlignmentCenter;
    contentLabel.textColor = [UIColor secondaryLabelColor];
    contentLabel.numberOfLines = 0;
    [self.view addSubview:contentLabel];
    
    // 示例图片视图
    UIImageView *imageView = [[UIImageView alloc] init];
    imageView.image = [UIImage systemImageNamed:@"photo"];
    imageView.tintColor = [UIColor systemBlueColor];
    imageView.contentMode = UIViewContentModeScaleAspectFit;
    [self.view addSubview:imageView];
    
    // 使用Auto Layout设置约束
    titleLabel.translatesAutoresizingMaskIntoConstraints = NO;
    contentLabel.translatesAutoresizingMaskIntoConstraints = NO;
    imageView.translatesAutoresizingMaskIntoConstraints = NO;
    
    [NSLayoutConstraint activateConstraints:@[
        // 标题标签约束
        [titleLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [titleLabel.topAnchor constraintEqualToAnchor:self.view.safeAreaLayoutGuide.topAnchor constant:40],
        [titleLabel.leadingAnchor constraintGreaterThanOrEqualToAnchor:self.view.leadingAnchor constant:20],
        [titleLabel.trailingAnchor constraintLessThanOrEqualToAnchor:self.view.trailingAnchor constant:-20],
        
        // 图片视图约束
        [imageView.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [imageView.topAnchor constraintEqualToAnchor:titleLabel.bottomAnchor constant:30],
        [imageView.widthAnchor constraintEqualToConstant:120],
        [imageView.heightAnchor constraintEqualToConstant:120],
        
        // 内容标签约束
        [contentLabel.centerXAnchor constraintEqualToAnchor:self.view.centerXAnchor],
        [contentLabel.topAnchor constraintEqualToAnchor:imageView.bottomAnchor constant:30],
        [contentLabel.leadingAnchor constraintEqualToAnchor:self.view.leadingAnchor constant:40],
        [contentLabel.trailingAnchor constraintEqualToAnchor:self.view.trailingAnchor constant:-40]
    ]];
}

- (void)dismissViewController {
    [self dismissViewControllerAnimated:YES completion:nil];
}

@end