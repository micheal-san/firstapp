//
//  PCAddMaintenanceLogView.m
//  plantcare094
//
//  Created by 111 on 2025/11/12.
//

#import "PCAddMaintenanceLogView.h"
#import "PCTextView.h"

@interface PCAddMaintenanceLogView ()

@property (nonatomic, strong) UIView *bgView;

@property (nonatomic, strong) UITextField *tfPlantName;
@property (nonatomic, strong) UITextField *tfMaintenanceLocation;
@property (nonatomic, strong) PCTextView *tvContent;

@property (nonatomic, strong) UILabel *lbRecordTime;
@property (nonatomic, strong) UITextField *tfRecordTime;
@property (nonatomic, strong) UIButton *btnSave;

@end

@implementation PCAddMaintenanceLogView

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
        [self pcInitUI];
    }
    return self;
}

- (void)pcInitUI {
    self.backgroundColor = [UIColor whiteColor];
    self.clipsToBounds = YES;
    self.layer.cornerRadius = 15;
    self.layer.maskedCorners = kCALayerMinXMinYCorner | kCALayerMaxXMinYCorner;
    
    UILabel *lbViewTitle = [UILabel new];
    lbViewTitle.text = @"Add Maintenance Log";
    lbViewTitle.font = [UIFont boldSystemFontOfSize:16];
    lbViewTitle.textColor = [UIColor blackColor];
    [self addSubview:lbViewTitle];
    
    UIButton *btnClose = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnClose setImage:[UIImage imageNamed:@"btn_close"] forState:UIControlStateNormal];
    [self addSubview:btnClose];
    
    UILabel *lbSeperator = [UILabel new];
    lbSeperator.backgroundColor = [PCTool PCGetColor:@"#F5F5F5"];
    [self addSubview:lbSeperator];
    
    UILabel *lbPlantName = [UILabel new];
    lbPlantName.text = @"Plant Name";
    lbPlantName.textColor = [UIColor blackColor];
    lbPlantName.font = [UIFont boldSystemFontOfSize:16];
    [self addSubview:lbPlantName];
    
    UITextField *tfPlantName = [UITextField new];
    tfPlantName.placeholder = @"Such as balconies and courtyards";
    tfPlantName.backgroundColor = [PCTool PCGetColor:@"#E9FFF3"];
    tfPlantName.clipsToBounds = YES;
    tfPlantName.layer.cornerRadius = 10;
    tfPlantName.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 0)];
    tfPlantName.leftViewMode = UITextFieldViewModeAlways;
    [self addSubview:tfPlantName];
    
    UILabel *lbMaintenanceLocation = [UILabel new];
    lbMaintenanceLocation.text = @"Maintenance Location";
    lbMaintenanceLocation.textColor = [UIColor blackColor];
    lbMaintenanceLocation.font = [UIFont boldSystemFontOfSize:16];
    [self addSubview:lbMaintenanceLocation];
    
    UITextField *tfMaintenanceLocation = [UITextField new];
    tfMaintenanceLocation.placeholder = @"Such as balconies and courtyards";
    tfMaintenanceLocation.backgroundColor = [PCTool PCGetColor:@"#E9FFF3"];
    tfMaintenanceLocation.clipsToBounds = YES;
    tfMaintenanceLocation.layer.cornerRadius = 10;
    tfMaintenanceLocation.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 0)];
    tfMaintenanceLocation.leftViewMode = UITextFieldViewModeAlways;
    [self addSubview:tfMaintenanceLocation];
    
    UILabel *lbRecordTime = [UILabel new];
    lbRecordTime.text = @"Record Time";
    lbRecordTime.textColor = [UIColor blackColor];
    lbRecordTime.font = [UIFont boldSystemFontOfSize:16];
    [self addSubview:lbRecordTime];
    
    UITextField *tfRecordTime = [UITextField new];
    tfRecordTime.placeholder = @"record time";
    tfRecordTime.backgroundColor = [PCTool PCGetColor:@"#F6F6F6"];
    tfRecordTime.clipsToBounds = YES;
    tfRecordTime.layer.cornerRadius = 10;
    tfRecordTime.leftView = [[UIView alloc] initWithFrame:CGRectMake(0, 0, 10, 0)];
    tfRecordTime.leftViewMode = UITextFieldViewModeAlways;
    [self addSubview:tfRecordTime];

    UILabel *lbMaintenanceContent = [UILabel new];
    lbMaintenanceContent.text = @"Maintenance Content";
    lbMaintenanceContent.textColor = [UIColor blackColor];
    lbMaintenanceContent.font = [UIFont boldSystemFontOfSize:16];
    [self addSubview:lbMaintenanceContent];
    
    PCTextView *tvContent = [PCTextView new];
    tvContent.placeholder = @"Such as watering, fertilizing, pruning, repotting, pest control, etc";
    tvContent.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    tvContent.backgroundColor = [PCTool PCGetColor:@"#E9FFF3"];
    tvContent.clipsToBounds = YES;
    tvContent.layer.cornerRadius = 10;
    [self addSubview:tvContent];
    
    [lbViewTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.mas_equalTo(15);
    }];
    
    [btnClose mas_makeConstraints:^(MASConstraintMaker *make) {
        make.right.mas_equalTo(-5);
        make.top.mas_equalTo(5);
        make.width.height.mas_equalTo(30);
    }];
    
    [lbSeperator mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.mas_equalTo(50);
        make.height.mas_equalTo(1);
    }];
    
    [lbPlantName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.mas_equalTo(70);
    }];
    
    [tfPlantName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.equalTo(lbPlantName.mas_bottom).offset(5);
        make.height.mas_equalTo(48);
    }];
    
    [lbMaintenanceLocation mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.equalTo(tfPlantName.mas_bottom).offset(20);
    }];
    
    [tfMaintenanceLocation mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.equalTo(lbMaintenanceLocation.mas_bottom).offset(5);
        make.height.mas_equalTo(48);
    }];
    
    [lbRecordTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.equalTo(tfMaintenanceLocation.mas_bottom).offset(20);
    }];
    
    [tfRecordTime mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.equalTo(lbRecordTime.mas_bottom).offset(5);
        make.height.mas_equalTo(48);
    }];
    
    [lbMaintenanceContent mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.equalTo(tfRecordTime.mas_bottom).offset(20);
    }];
    
    [tvContent mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.equalTo(lbMaintenanceContent.mas_bottom).offset(5);
        make.height.mas_equalTo(120);
    }];

    CGFloat btnWidth = SCREEN_WIDTH_pc - 40;
    CGFloat btnHeight = 48;
    UIImage *image = [PCTool PCImageWithColor:[PCTool PCGetColor:@"#01E168"] size:CGSizeMake(btnWidth, btnHeight)];
    UIButton *btnSave = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnSave setTitle:@"Add" forState:UIControlStateNormal];
//    [btnSave setImage:[UIImage imageNamed:@"home_add"] forState:UIControlStateNormal];
    [btnSave setTitleColor:[UIColor whiteColor] forState:UIControlStateNormal];
    [btnSave setBackgroundImage:image forState:UIControlStateNormal];
    btnSave.clipsToBounds = YES;
    btnSave.layer.cornerRadius = btnHeight/2;
    btnSave.imageEdgeInsets = UIEdgeInsetsMake(0, -10, 0, 0);
    btnSave.titleLabel.font = [UIFont boldSystemFontOfSize:16];
    [self addSubview:btnSave];
    _btnSave = btnSave;
    
    [btnSave mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(20);
        make.right.mas_equalTo(-20);
        make.bottom.mas_equalTo(-34);
        make.height.mas_equalTo(btnHeight);
    }];
    
    [btnClose addTarget:self action:@selector(actionClose) forControlEvents:UIControlEventTouchUpInside];
    [btnSave addTarget:self action:@selector(actionSave) forControlEvents:UIControlEventTouchUpInside];
    
    _tfPlantName = tfPlantName;
    _tfMaintenanceLocation = tfMaintenanceLocation;
    _tvContent = tvContent;
    _lbRecordTime = lbRecordTime;
    _tfRecordTime = tfRecordTime;
}

- (void)actionClose {
    [self.bgView removeFromSuperview];
    [self removeFromSuperview];
}

- (void)actionSave {
    if (_tfPlantName.text.length == 0) {
        [PCTool PCShowToast:@"please input a plant name"];
        return;
    }
    
    if (_tfMaintenanceLocation.text.length == 0) {
        [PCTool PCShowToast:@"please input a location"];
        return;
    }
    
    if (_tvContent.text.length == 0) {
        [PCTool PCShowToast:@"please input a content"];
        return;
    }
    
    PCLogModel *model = [PCLogModel new];
    model.logid = [NSString stringWithFormat:@"%d", [[NSDate date] hash]];
    model.plantName = _tfPlantName.text;
    model.maintenanceLocation = _tfMaintenanceLocation.text;
    model.content = _tvContent.text;
    model.date = [NSDate date];
    
    [PCTool PCShowToast:@"add log succeed~"];
    [[PCDataManager sharedInstance] addLog:model];
    
    dispatch_after(dispatch_time(DISPATCH_TIME_NOW, (int64_t)(0.3 * NSEC_PER_SEC)), dispatch_get_main_queue(), ^{
        [self actionClose];
    });
}

- (void)show {
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    if (!window) {
        window = [[UIApplication sharedApplication].windows firstObject];
    }
    
    [window addSubview:self.bgView];
    [window addSubview:self];
//    self.center = CGPointMake(window.bounds.size.width / 2, (kLTAddRecordViewHeight+120) * 0.5);
    self.center = CGPointMake(window.bounds.size.width / 2, SCREEN_HEIGHT_pc);
//    self.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
//        self.alpha = 1.0;
        self.center = CGPointMake(window.bounds.size.width / 2, (SCREEN_HEIGHT_pc-kPCAddMaintenanceLogViewHeight/2));
    }];
    
    if (_logModel) {
        _lbRecordTime.hidden = NO;
        _tfRecordTime.hidden = NO;
        [_btnSave setTitle:@"Confirm" forState:UIControlStateNormal];
        
        _tfPlantName.text = _logModel.plantName;
        _tfMaintenanceLocation.text = _logModel.maintenanceLocation;
        
        NSDateFormatter *formatter = [NSDateFormatter new];
        [formatter setDateFormat:@"MMM dd, yyyy"];
        _tfRecordTime.text = [formatter stringFromDate:_logModel.date];
        
        _tvContent.text = _logModel.content;
        _btnSave.hidden = YES;
    } else {
        _lbRecordTime.hidden = YES;
        _tfRecordTime.hidden = YES;
        
    }
}

@end
