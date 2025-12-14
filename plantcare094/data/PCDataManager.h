//
//  PCDataManager.h
//  plantcare094
//
//  Created by 111 on 2025/11/12.
//

#import <Foundation/Foundation.h>
#import "PCLogModel.h"

NS_ASSUME_NONNULL_BEGIN

#define kDataChangeNoti @"data_change"
#define SharedDataManager [PCDataManager sharedInstance]

@interface PCDataManager : NSObject

@property (nonatomic, strong) NSMutableArray *logArray;

+ (instancetype)sharedInstance;
- (void)addLog:(PCLogModel *)model;
- (void)deleteLog:(PCLogModel *)model;

@end

NS_ASSUME_NONNULL_END
