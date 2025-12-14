//
//  PCLogModel.h
//  plantcare094
//
//  Created by 111 on 2025/11/12.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PCLogModel : NSObject

@property (nonatomic, strong) NSString *logid;
@property (nonatomic, strong) NSString *plantName;
@property (nonatomic, strong) NSString *maintenanceLocation;
@property (nonatomic, strong) NSString *content;
@property (nonatomic, strong) NSDate *date;

@end

NS_ASSUME_NONNULL_END
