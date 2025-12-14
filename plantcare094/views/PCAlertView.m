//
//  PCAlertView.m


#import "PCAlertView.h"

@interface PCAlertView ()

@property (nonatomic, strong) UIView *maskView;

@property (nonatomic, strong) UILabel *lbTitle;
@property (nonatomic, strong) UILabel *lbContent;

@end

@implementation PCAlertView

- (UIView *)maskView {
    if (_maskView == nil) {
        _maskView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH_pc, SCREEN_HEIGHT_pc)];
        _maskView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.5];
    }
    
    return _maskView;
}

- (void)setTitle:(NSString *)title {
    _title = title;
    _lbTitle.text = title;
}

- (void)setContent:(NSString *)content {
    _content = content;
    _lbContent.text = content;
}
- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self HUInitUI];
    }
    return self;
}

- (void)HUInitUI {
    self.backgroundColor = [UIColor whiteColor];
    self.clipsToBounds = YES;
    self.layer.cornerRadius = 15;
    
    UILabel *lbTitle = [UILabel new];
    lbTitle.textColor = [UIColor blackColor];
    lbTitle.textAlignment = NSTextAlignmentCenter;
    lbTitle.font = [UIFont systemFontOfSize:18 weight:UIFontWeightMedium];
    [self addSubview:lbTitle];
    
    UILabel *lbContent = [UILabel new];
    lbContent.textColor = [PCTool PCGetColor:@"#474747"];
    lbContent.font = [UIFont systemFontOfSize:14];
    lbContent.textAlignment = NSTextAlignmentCenter;
    lbContent.numberOfLines = 0;
    [self addSubview:lbContent];
    
    [lbTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.right.mas_equalTo(-10);
        make.top.mas_equalTo(20);
    }];
    
    [lbContent mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(10);
        make.right.mas_equalTo(-10);
        make.top.equalTo(lbTitle.mas_bottom).offset(10);
    }];
    
    UIButton *btnCancel = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnCancel setTitle:@"Cancel" forState:UIControlStateNormal];
    [btnCancel setTitleColor:[UIColor blackColor] forState:UIControlStateNormal];
    CGFloat btnWidth = self.frame.size.width/2;
    CGFloat btnHeight = 42;
    [self addSubview:btnCancel];
        
    UIButton *btnAdd = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnAdd setTitle:@"Delete" forState:UIControlStateNormal];
    [btnAdd setTitleColor:[PCTool PCGetColor:@"#01E168"] forState:UIControlStateNormal];
    btnAdd.clipsToBounds = YES;
    btnAdd.layer.cornerRadius = 21;
    [self addSubview:btnAdd];
    
    [btnCancel mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.bottom.mas_equalTo(0);
        make.width.mas_equalTo(btnWidth);
        make.height.mas_equalTo(btnHeight);
    }];
    
    [btnAdd mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(0);
        make.bottom.mas_equalTo(0);
        make.width.mas_equalTo(btnWidth);
        make.height.mas_equalTo(btnHeight);
    }];
    
    UILabel *lbLine = [UILabel new];
    lbLine.backgroundColor = [[UIColor lightGrayColor] colorWithAlphaComponent:0.3];
    [self addSubview:lbLine];
    
    UILabel *lbVerticalLine = [UILabel new];
    lbVerticalLine.backgroundColor = [[UIColor lightGrayColor] colorWithAlphaComponent:0.3];
    [self addSubview:lbVerticalLine];
    
    [lbLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.bottom.equalTo(btnCancel.mas_top);
        make.height.mas_equalTo(1);
    }];
    
    [lbVerticalLine mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(btnCancel.mas_right);
        make.top.bottom.equalTo(btnCancel);
        make.width.mas_equalTo(1);
    }];
    
    [btnCancel addTarget:self action:@selector(actionCancel) forControlEvents:UIControlEventTouchUpInside];
    [btnAdd addTarget:self action:@selector(actionOk) forControlEvents:UIControlEventTouchUpInside];
    _lbTitle = lbTitle;
    _lbContent = lbContent;
}

- (void)actionCancel {
    [self.maskView removeFromSuperview];
    [self removeFromSuperview];
}

- (void)actionOk {
    if (self.okBlock) {
        self.okBlock();
    }
    
    [self actionCancel];
}

- (void)show {
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    if (!window) {
        window = [[UIApplication sharedApplication].windows firstObject];
    }
    
    [window addSubview:self.maskView];
    [window addSubview:self];
    self.center = CGPointMake(window.bounds.size.width / 2, window.bounds.size.height * 0.5);
    self.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.alpha = 1.0;
    }];
}

@end
