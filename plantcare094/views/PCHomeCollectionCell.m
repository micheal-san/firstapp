//
//  PCHomeCollectionCell.m
//  plantcare094
//
//  Created by 111 on 2025/11/9.
//

#import "PCHomeCollectionCell.h"

@implementation PCHomeCollectionCell

- (instancetype)initWithFrame:(CGRect)frame
{
    self = [super initWithFrame:frame];
    if (self) {
        [self pcInitUI];
    }
    return self;
}

- (void)pcInitUI {
    UIView *contentview = self.contentView;
    
    UIImageView *imgBg = [UIImageView new];
    imgBg.image = [UIImage imageNamed:@"home_cell_bg"];
    [contentview addSubview:imgBg];
    
    UILabel *lbTitle = [UILabel new];
    lbTitle.text = @"Osmanthus";
    lbTitle.font = [UIFont boldSystemFontOfSize:16];
    lbTitle.textColor = [UIColor blackColor];
    [contentview addSubview:lbTitle];
    
    UILabel *lbDesc = [UILabel new];
    lbDesc.text = @"Courtyard";
    lbDesc.font = [UIFont systemFontOfSize:14];
    lbDesc.textColor = [PCTool PCGetColor:@"#999999"];
    [contentview addSubview:lbDesc];
    
    UILabel *lbDate = [UILabel new];
    lbDate.text = @"June 13, 2025";
    lbDate.textColor = [PCTool PCGetColor:@"#999999"];
    lbDate.font = [UIFont systemFontOfSize:12 weight:UIFontWeightMedium];
    [contentview addSubview:lbDate];
    
    UIButton *btnDetail = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnDetail setImage:[UIImage imageNamed:@"home_cell_detail"] forState:UIControlStateNormal];
    [contentview addSubview:btnDetail];
    
    UIButton *btnDelete = [UIButton buttonWithType:UIButtonTypeCustom];
    [btnDelete setImage:[UIImage imageNamed:@"home_cell_delete"] forState:UIControlStateNormal];
    [contentview addSubview:btnDelete];
    
    [imgBg mas_makeConstraints:^(MASConstraintMaker *make) {
        make.edges.insets(UIEdgeInsetsZero);
    }];
    
    [lbTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.mas_equalTo(15);
    }];
    
    [lbDesc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.equalTo(lbTitle.mas_bottom).offset(5);
    }];
    
    [lbDate mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.top.equalTo(lbDesc.mas_bottom).offset(15);
    }];
    
    [btnDetail mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.bottom.mas_equalTo(-55);
        make.height.mas_equalTo(30);
    }];
    
    [btnDelete mas_makeConstraints:^(MASConstraintMaker *make) {
        make.centerX.mas_equalTo(0);
        make.bottom.mas_equalTo(-15);
        make.height.mas_equalTo(30);
    }];
    
    _lbTitle = lbTitle;
    _lbContent = lbDesc;
    _lbDate = lbDate;
    
    [btnDetail addTarget:self action:@selector(actionDetail) forControlEvents:UIControlEventTouchUpInside];
    [btnDelete addTarget:self action:@selector(actionDelete) forControlEvents:UIControlEventTouchUpInside];
}

- (void)actionDetail {
    if (self.detailBlock) {
        self.detailBlock(self.idxPath);
    }
}

- (void)actionDelete {
    if (self.deleteBlock) {
        self.deleteBlock(self.idxPath);
    }
}

@end
