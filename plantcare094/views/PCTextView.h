//
//  PCTextView.h
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface PCTextView : UITextView

@property (nonatomic, strong) NSString *placeholder; // 占位文字
@property (nonatomic, strong) UIColor *placeholderColor; // 占位文字颜色

@end

NS_ASSUME_NONNULL_END
