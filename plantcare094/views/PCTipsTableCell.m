//
//  PCTipsTableCell.m
//  plantcare094
//
//  Created by 111 on 2025/11/9.
//

#import "PCTipsTableCell.h"

@implementation PCTipsTableCell

- (instancetype)initWithStyle:(UITableViewCellStyle)style reuseIdentifier:(NSString *)reuseIdentifier {
    if (self = [super initWithStyle:style reuseIdentifier:reuseIdentifier]) {
        self.selectionStyle = UITableViewCellSelectionStyleNone;
        [self pcInitUI];
    }
    
    return self;
}

- (void)pcInitUI {
    UIView *contentview = [UIView new];
    [self.contentView addSubview:contentview];
    
    [contentview mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(15);
        make.right.mas_equalTo(-15);
        make.top.mas_equalTo(5);
        make.bottom.mas_equalTo(-5);
    }];
    
    UILabel *lbIcon = [UILabel new];
    lbIcon.backgroundColor = [PCTool PCGetColor:@"#FAE92C"];
    lbIcon.clipsToBounds = YES;
    lbIcon.layer.cornerRadius = 4;
    [contentview addSubview:lbIcon];
    
    UILabel *lbTitle = [UILabel new];
    lbTitle.text = @"Watering Can";
    lbTitle.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    lbTitle.textColor = [UIColor blackColor];
    [contentview addSubview:lbTitle];
    
    UILabel *lbDesc = [UILabel new];
    lbDesc.text = @"Description: Used for precise watering to avoid water accumulation in plant roots or excessive moisture in leaves.";
    lbDesc.numberOfLines = 0;
    lbDesc.textColor = [PCTool PCGetColor:@"#999999"];
    lbDesc.font = [UIFont systemFontOfSize:14 weight:UIFontWeightMedium];
    [contentview addSubview:lbDesc];
    
    [lbIcon mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.mas_equalTo(0);
        make.width.height.mas_equalTo(8);
    }];
    
    [lbTitle mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.equalTo(lbIcon.mas_right).offset(5);
        make.centerY.equalTo(lbIcon);
    }];
    
    [lbDesc mas_makeConstraints:^(MASConstraintMaker *make) {
        make.left.mas_equalTo(0);
        make.top.equalTo(lbTitle.mas_bottom).offset(5);
        make.right.mas_equalTo(0);
        make.bottom.mas_equalTo(-5);
    }];
    
    _lbIcon = lbIcon;
    _lbTitle = lbTitle;
    _lbDesc = lbDesc;
}

- (void)awakeFromNib {
    [super awakeFromNib];
    // Initialization code
}

- (void)setSelected:(BOOL)selected animated:(BOOL)animated {
    [super setSelected:selected animated:animated];

    // Configure the view for the selected state
}

@end
