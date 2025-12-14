//
//  PCAboutViewController.m
//  plantcare094
//
//  Created by 111 on 2025/11/12.
//

#import "PCAboutViewController.h"

@interface PCAboutViewController ()

@end

@implementation PCAboutViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    // Do any additional setup after loading the view.
    UIImageView *imgBg = [UIImageView new];
    imgBg.image = [UIImage imageNamed:@"about_bg"];
    [self.view addSubview:imgBg];
    
    [imgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.right.mas_equalTo(0);
        make.top.bottom.mas_equalTo(0);
    }];
    
    UIButton *btnBack = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnBack setImage:[UIImage imageNamed:@"btn_back"] forState:UIControlStateNormal];
    [self.view addSubview:btnBack];
    
    UILabel *lbCenterTitle = [UILabel new];
    lbCenterTitle.text = @"Settings";
    lbCenterTitle.textColor = [UIColor blackColor];
    lbCenterTitle.font = [UIFont boldSystemFontOfSize:20];
    [self.view addSubview:lbCenterTitle];
    
    CGFloat statusBarHeight = [UIApplication sharedApplication].statusBarFrame.size.height;
    CGFloat navHeight = 40;
    [btnBack mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(statusBarHeight);
        make.width.height.mas_equalTo(navHeight);
    }];
    
    [lbCenterTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.centerY.equalTo(btnBack);
    }];
    
    [btnBack addTarget:self action:@selector(actionBack) forControlEvents:UIControlEventTouchUpInside];
    
    UIImageView *imgLogo = [UIImageView new];
    imgLogo.image = [UIImage imageNamed:@"logo"];
    imgLogo.clipsToBounds = YES;
    imgLogo.layer.cornerRadius = 10;
    [self.view addSubview:imgLogo];
    
    UILabel *lbAppName = [UILabel new];
    lbAppName.text = @"PlantCare+";
    lbAppName.textColor = [UIColor blackColor];
    lbAppName.font = [UIFont systemFontOfSize:16 weight:UIFontWeightMedium];
    [self.view addSubview:lbAppName];
    
    UILabel *lbVersion = [UILabel new];
    lbVersion.text = [NSString stringWithFormat:@"v%@", [[NSBundle mainBundle] objectForInfoDictionaryKey:@"CFBundleShortVersionString"]];
    lbVersion.textColor = [UIColor blackColor];
    lbVersion.font = [UIFont systemFontOfSize:12];
    lbVersion.textAlignment = NSTextAlignmentCenter;
    lbVersion.backgroundColor = [PCTool PCGetColor:@"#01E168"];
    lbVersion.clipsToBounds = YES;
    lbVersion.layer.cornerRadius = 12;
    [self.view addSubview:lbVersion];
    
    UILabel *lbAboutUs = [UILabel new];
    lbAboutUs.text = @"ABOUT US";
    lbAboutUs.textColor = [UIColor blackColor];
    lbAboutUs.font = [UIFont boldSystemFontOfSize:18];
    [self.view addSubview:lbAboutUs];
    
    UILabel *lbDesc = [UILabel new];
    lbDesc.text = @"An intelligent maintenance assistant designed specifically for plant enthusiasts, allowing you to manage the growth process of every green plant like keeping a diary. Whether it's succulents on the balcony or roses in the yard, you can easily add maintenance logs to record details such as watering, fertilizing, pruning, and quickly trace the maintenance history with the search function.\nThe application has a built-in list of plant maintenance supplies, including basic tools, fertilizers, pest control products, etc., with instructions to help you maintain them scientifically and avoid misuse. PlantCare+enables flower and grass cultivation to no longer rely solely on intuition, but to have traceable and healthy growth, making every leaf more vibrant.";
    lbDesc.textAlignment = NSTextAlignmentCenter;
    lbDesc.numberOfLines = 0;
    lbDesc.textColor = [PCTool PCGetColor:@"#999999"];
    lbDesc.font = [UIFont systemFontOfSize:14];
    [self.view addSubview:lbDesc];
    
    [imgLogo mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.mas_equalTo(140);
        make.width.height.mas_equalTo(100);
    }];
    
    [lbAppName mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.equalTo(imgLogo.mas_bottom).offset(15);
    }];
    
    [lbVersion mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.equalTo(lbAppName.mas_bottom).offset(20);
        make.width.mas_equalTo(75);
        make.height.mas_equalTo(24);
    }];
    
    [lbAboutUs mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.equalTo(lbVersion.mas_bottom).offset(30);
    }];
    
    [lbDesc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(30);
        make.right.mas_equalTo(-30);
        make.top.equalTo(lbAboutUs.mas_bottom).offset(10);
//        make.bottom.mas_equalTo(0);
    }];
    
}

- (void)actionBack {
    [self.navigationController popViewControllerAnimated:YES];
}

@end
