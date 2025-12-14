//
//  PCTool.h
//  plantcare094
//
//  Created by 111 on 2025/11/9.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface PCTool : NSObject

+ (UIColor *)PCGetColor:(NSString *)colorStr;
+ (UIImage *)PCImageWithColor:(UIColor *)color size:(CGSize)size;

+ (void)PCShowToast:(NSString *)message duration:(NSTimeInterval)duration;
+ (void)PCShowToast:(NSString *)message;

@end

NS_ASSUME_NONNULL_END
