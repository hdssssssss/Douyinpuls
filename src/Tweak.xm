#import <Foundation/Foundation.h>
#import <UIKit/UIKit.h>
#import "Sources/DPSettings.h"

static NSString * const DPExpectedBundleID = @"com.ss.iphone.ugc.Aweme";

%ctor {
    @autoreleasepool {
        NSString *bundleID = NSBundle.mainBundle.bundleIdentifier ?: @"";
        if (![bundleID isEqualToString:DPExpectedBundleID]) {
            NSLog(@"[DouyinPlus] Not loading for bundle: %@", bundleID);
            return;
        }

        NSLog(@"[DouyinPlus] Loaded scaffold for Douyin build 41.7.0");
        // Integration point:
        // Add verified 41.7.0 Logos hooks only after class/selector discovery.
        // Avoid guessing private APIs: incorrect hooks can crash the host app.
        [DPSettings registerDefaults];
    }
}
