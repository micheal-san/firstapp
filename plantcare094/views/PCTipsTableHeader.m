//
//  PCTipsTableHeader.m
//  plantcare094
//
//  Created by 111 on 2025/11/9.
//

#import "PCTipsTableHeader.h"

@implementation PCTipsTableHeader

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self pcInitUI];
    }
    return self;
}

- (void)pcInitUI {
    UIImageView *imgIcon = [UIImageView new];
    imgIcon.image = [UIImage imageNamed:@"home_cellicon1"];
    [self addSubview:imgIcon];
    
    UILabel *lbContent = [UILabel new];
    lbContent.text = @"Basic Maintenance Category";
    lbContent.textColor = [UIColor blackColor];
    lbContent.font = [UIFont boldSystemFontOfSize:14];
    [self addSubview:lbContent];
    
    [imgIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.top.mas_equalTo(5);
        make.width.height.mas_equalTo(16);
    }];
    
    [lbContent mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(imgIcon.mas_right).offset(10);
        make.centerY.equalTo(imgIcon);
    }];
    
    _imgIcon = imgIcon;
    _lbTitle = lbContent;
}

@end
