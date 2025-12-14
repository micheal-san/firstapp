//
//  PCAddMaintenanceLogView.h
//  plantcare094
//
//  Created by 111 on 2025/11/12.
//

#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

#define kPCAddMaintenanceLogViewHeight 600
@interface PCAddMaintenanceLogView : UIView

- (void)show;

@property (nonatomic, strong) PCLogModel *logModel;

@end

NS_ASSUME_NONNULL_END
