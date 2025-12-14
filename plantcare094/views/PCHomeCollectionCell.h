//
//  PCHomeCollectionCell.h
//  plantcare094
//
//  Created by 111 on 2025/11/9.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^CellDetailBlock)(NSIndexPath *);

@interface PCHomeCollectionCell : UICollectionViewCell

@property (nonatomic, strong) NSIndexPath *idxPath;
@property (nonatomic, strong) UILabel *lbTitle;
@property (nonatomic, strong) UILabel *lbContent;
@property (nonatomic, strong) UILabel *lbDate;

@property (nonatomic, strong) CellDetailBlock detailBlock;
@property (nonatomic, strong) CellDetailBlock deleteBlock;

@end

NS_ASSUME_NONNULL_END
