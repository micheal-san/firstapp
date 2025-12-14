//
//  PCConfirmDeleteView.m

#import "PCConfirmDeleteView.h"

@interface PCConfirmDeleteView ()

@property (nonatomic, strong) UIView *bgView;

@end

@implementation PCConfirmDeleteView

- (UIView *)bgView {
    if (_bgView == nil) {
        _bgView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, SCREEN_WIDTH_pc, SCREEN_HEIGHT_pc)];
        _bgView.backgroundColor = [[UIColor blackColor] colorWithAlphaComponent:0.3];
    }
    
    return _bgView;
}

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self ltInitUI];
    }
    return self;
}

- (void)ltInitUI {
    self.clipsToBounds = YES;
    self.layer.cornerRadius = 15;
    self.backgroundColor = [UIColor whiteColor];
    
    UILabel *lbTitle = [UILabel new];
    lbTitle.text = @"Confirm Delete";
    lbTitle.textColor = [PCTool PCGetColor:@"#2A2A2A"];
    lbTitle.font = [UIFont boldSystemFontOfSize:18];
    [self addSubview:lbTitle];
    
    UIButton *btnClose = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnClose setImage:[UIImage imageNamed:@"btn_close"] forState:UIControlStateNormal];
    [self addSubview:btnClose];
    
    UILabel *lbSeparator = [UILabel new];
    lbSeparator.backgroundColor = [PCTool PCGetColor:@"#F5F5F5"];
    [self addSubview:lbSeparator];

    UILabel *lbContent = [UILabel new];
    lbContent.text = @"Cannot be restored after deletion. Are you sure you want to delete it?";
    lbContent.textColor = [PCTool PCGetColor:@"#999999"];
    lbContent.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    lbContent.numberOfLines = 0;
    [self addSubview:lbContent];
    
    [lbTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.mas_equalTo(15);
    }];
    
    [btnClose mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(15);
        make.width.height.mas_equalTo(10);
    }];
    
    [lbSeparator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(50);
        make.height.mas_equalTo(1);
    }];
    
    [lbContent mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(70);
    }];
    
    CGFloat btnWidth = SCREEN_WIDTH_pc - 70;
    CGFloat btnHeight = 44;
    UIImage *image = [PCTool PCImageWithColor:[PCTool PCGetColor:@"#FFC334"] size:CGSizeMake(btnWidth, btnHeight)];
    UIButton *btnSave = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnSave setTitle:@"Delete" forState:UIControlStateNormal];
    [btnSave setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [btnSave setBackgroundImage:image forState:UIControlStateNormal];
    btnSave.clipsToBounds = YES;
    btnSave.layer.cornerRadius = 22;
    [self addSubview:btnSave];
    
    [btnSave mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.right.mas_equalTo(-20);
        make.bottom.mas_equalTo(-20);
        make.height.mas_equalTo(44);
    }];
    
    [btnClose addTarget:self action:@selector(actionClose) forControlEvents:UIControlEventTouchUpInside];
    [btnSave addTarget:self action:@selector(actionSave) forControlEvents:UIControlEventTouchUpInside];
}

- (void)actionSave {
    if (self.deleteBlock) {
        self.deleteBlock();
    }
    
    [self actionClose];
}

- (void)actionClose {
    [self.bgView removeFromSuperview];
    [self removeFromSuperview];
}

- (void)show {
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    if (!window) {
        window = [[UIApplication sharedApplication].windows firstObject];
    }
    
    [window addSubview:self.bgView];
    [window addSubview:self];
    self.center = CGPointMake(window.bounds.size.width / 2, window.bounds.size.height * 0.5);
    self.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        self.alpha = 1.0;
    }];
}


@end
