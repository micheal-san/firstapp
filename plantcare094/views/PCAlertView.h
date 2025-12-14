//
//  PCAlertView.h

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

typedef void (^AlertOkBlock)(void);
@interface PCAlertView : UIView

@property (nonatomic, strong) NSString *title;
@property (nonatomic, strong) NSString *content;

@property (nonatomic, strong) AlertOkBlock okBlock;

- (void)show;

@end

NS_ASSUME_NONNULL_END
