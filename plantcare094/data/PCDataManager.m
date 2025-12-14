//
//  PCDataManager.m
//  plantcare094
//
//  Created by 111 on 2025/11/12.
//

#import "PCDataManager.h"

#define log_filename [NSSearchPathForDirectoriesInDomains(NSDocumentDirectory, NSUserDomainMask, YES).firstObject stringByAppendingPathComponent:@"logs.plist"]

@implementation PCDataManager

- (NSMutableArray *)logArray {
    if (_logArray == nil) {
        _logArray = [NSMutableArray array];
    }
    
    return _logArray;
}

+ (instancetype)sharedInstance {
    static PCDataManager *instance = nil;
    static dispatch_once_t onceToken;
    dispatch_once(&onceToken, ^{
        instance = [[PCDataManager alloc] init];
    });
    
    return instance;
}

- (id)init {
    if (self = [super init]) {
        [self readRecordData];
    }
    
    return self;
}

- (void)addLog:(PCLogModel *)model {
    [self.logArray insertObject:model atIndex:0];
    
    [self saveLogData];
}

- (void)deleteLog:(PCLogModel *)model {
    for (PCLogModel *tmpModel in self.logArray) {
        if ([tmpModel.logid isEqualToString:model.logid]) {
            [self.logArray removeObject:tmpModel];
            break;
        }
    }
    
    [self saveLogData];
}

- (void)saveLogData {
    NSMutableArray *modelArr = [NSMutableArray array];
    for (PCLogModel *model in self.logArray) {
        NSString *jsonStr = [model yy_modelToJSONString];
        [modelArr addObject:jsonStr];
    }
    
    NSLog(@"diary_filename: %@", log_filename);
    BOOL success = [modelArr writeToFile:log_filename atomically:YES];
    if (success) {
        NSLog(@"写入成功");
    } else {
        NSLog(@"写入失败");
    }
    
    [[NSNotificationCenter defaultCenter] postNotificationName:kDataChangeNoti object:nil];
}

- (void)readRecordData {
    NSString *filePath = log_filename;
    NSArray *array = [NSArray arrayWithContentsOfFile:filePath];
    for (NSString *str in array) {
        NSData *jsonData = [str dataUsingEncoding:NSUTF8StringEncoding];
        NSError *error = nil;
        // 将 NSData 转换为 JSON 对象
        id jsonObject = [NSJSONSerialization JSONObjectWithData:jsonData
                                                        options:kNilOptions
                                                          error:&error];
        PCLogModel *model = [[PCLogModel alloc] init];
        [model yy_modelSetWithJSON:jsonObject];
        
        [self.logArray addObject:model];
    }
}


@end
