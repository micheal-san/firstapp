//
//  LTConfirmDeleteView.h
//  NutriLog092
//
//  Created by 111 on 2025/11/6.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^ConfirmDeleteBlock)(void);
@interface PCConfirmDeleteView : UIView

- (void)show;

@property (nonatomic, strong) ConfirmDeleteBlock deleteBlock;

@end

NS_ASSUME_NONNULL_END
