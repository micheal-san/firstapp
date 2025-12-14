//
//  AppDelegate.m
//  plantcare094
//
//  Created by 111 on 2025/11/8.
//

#import "AppDelegate.h"
#import "PCMainController.h"

@interface AppDelegate ()

@end

@implementation AppDelegate


- (BOOL)application:(UIApplication *)application didFinishLaunchingWithOptions:(NSDictionary *)launchOptions {
    // Override point for customization after application launch.
    self.window = [[UIWindow alloc] initWithFrame:[UIScreen mainScreen].bounds];
//    UINavigationController *nav = [[UINavigationController alloc] initWithRootViewController:[ELMainController new]];
    self.window.rootViewController = [[UINavigationController alloc] initWithRootViewController:[PCMainController new]];
    [self.window makeKeyAndVisible];

    return YES;
}

@end
