//
//  PCTool.m
//  plantcare094
//
//  Created by 111 on 2025/11/9.
//

#import "PCTool.h"

@implementation PCTool

+ (UIColor *)PCGetColor:(NSString *)colorStr {
    NSString *str =[[colorStr stringByTrimmingCharactersInSet:[NSCharacterSet whitespaceAndNewlineCharacterSet]] uppercaseString];
    if(str.length <6)
        return [UIColor clearColor];
    if ([str hasPrefix:@"0x"])
        str = [str substringFromIndex:2];
    if([str hasPrefix:@"#"])
        str = [str substringFromIndex:1];
    if(str.length != 6)
        return [UIColor clearColor];
    NSRange range;
    range.location =0;
    range.length = 2;
    NSString *rStr = [str substringWithRange:range];
    range.location = 2;
    NSString *gStr = [str substringWithRange:range];
    range.location = 4;
    NSString *bStr = [str substringWithRange:range];
    unsigned int r,g,b;
    [[NSScanner scannerWithString:rStr] scanHexInt:&r];
    [[NSScanner scannerWithString:gStr] scanHexInt:&g];
    [[NSScanner scannerWithString:bStr] scanHexInt:&b];// 注意:myColor是自定义宏;
    
    return [UIColor colorWithRed:r/255.0 green:g/255.0 blue:b/255.0 alpha:1.0];
}

+ (UIImage *)PCImageWithColor:(UIColor *)color size:(CGSize)size {
    CGRect rect = CGRectMake(0.0f, 0.0f, size.width, size.height);
    UIGraphicsBeginImageContext(rect.size);
    CGContextRef context = UIGraphicsGetCurrentContext();

    CGContextSetFillColorWithColor(context, [color CGColor]);
    CGContextFillRect(context, rect);

    UIImage *image = UIGraphicsGetImageFromCurrentImageContext();
    UIGraphicsEndImageContext();

    return image;
}

+ (void)PCShowToast:(NSString *)message duration:(NSTimeInterval)duration {
    // 获取keyWindow
    UIWindow *window = [UIApplication sharedApplication].keyWindow;
    if (!window) {
        window = [[UIApplication sharedApplication].windows firstObject];
    }
    
    // 创建容器视图
    UIView *toastView = [[UIView alloc] init];
    toastView.backgroundColor = [UIColor colorWithWhite:0 alpha:0.7];
    toastView.layer.cornerRadius = 10;
    toastView.clipsToBounds = YES;
    
    // 创建标签
    UILabel *messageLabel = [[UILabel alloc] init];
    messageLabel.text = message;
    messageLabel.textColor = [UIColor whiteColor];
    messageLabel.textAlignment = NSTextAlignmentCenter;
    messageLabel.numberOfLines = 0;
    messageLabel.font = [UIFont systemFontOfSize:14];
    
    // 计算大小
    CGFloat maxWidth = window.bounds.size.width - 80;
    CGSize textSize = [message boundingRectWithSize:CGSizeMake(maxWidth, CGFLOAT_MAX)
                                          options:NSStringDrawingUsesLineFragmentOrigin
                                       attributes:@{NSFontAttributeName: messageLabel.font}
                                          context:nil].size;
    
    CGFloat padding = 16;
    CGFloat labelWidth = textSize.width + padding;
    CGFloat labelHeight = textSize.height + padding;
    
    // 设置frame
    toastView.frame = CGRectMake(0, 0, labelWidth, labelHeight);
    toastView.center = CGPointMake(window.bounds.size.width / 2, window.bounds.size.height * 0.5);
    messageLabel.frame = toastView.bounds;
    
    // 添加到视图层级
    [toastView addSubview:messageLabel];
    [window addSubview:toastView];
    
    // 设置动画
    toastView.alpha = 0;
    [UIView animateWithDuration:0.3 animations:^{
        toastView.alpha = 1;
    } completion:^(BOOL finished) {
        [UIView animateWithDuration:0.3 delay:duration options:UIViewAnimationOptionCurveEaseInOut animations:^{
            toastView.alpha = 0;
        } completion:^(BOOL finished) {
            [toastView removeFromSuperview];
        }];
    }];
}

+ (void)PCShowToast:(NSString *)message {
    NSTimeInterval duration = 0.3;
    [self PCShowToast:message duration:duration];
}

@end
