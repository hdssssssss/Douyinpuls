#import "DPSettings.h"

@implementation DPSettings
+ (void)registerDefaults {
    [[NSUserDefaults standardUserDefaults] registerDefaults:@{
        @"DPConfirmLike": @YES,
        @"DPConfirmFollow": @YES,
        @"DPConfirmFavorite": @YES,
        @"DPShowProgress": @YES,
        @"DPShowAuthorLocation": @YES
    }];
}
@end
