#import "DPConfirmCoordinator.h"

@implementation DPConfirmCoordinator

+ (void)confirmAction:(DPConfirmAction)action
        fromPresenter:(UIViewController *)presenter
           completion:(void (^)(BOOL))completion {
    if (!presenter || !completion) return;

    NSString *title = @"Douyin Plus";
    NSString *message = nil;
    switch (action) {
        case DPConfirmActionLike: message = @"确定要点赞这条视频吗？"; break;
        case DPConfirmActionFollow: message = @"确定要关注该用户吗？"; break;
        case DPConfirmActionFavorite: message = @"确定要收藏这条视频吗？"; break;
    }

    UIAlertController *alert =
        [UIAlertController alertControllerWithTitle:title
                                            message:message
                                     preferredStyle:UIAlertControllerStyleAlert];

    [alert addAction:[UIAlertAction actionWithTitle:@"取消"
                                             style:UIAlertActionStyleCancel
                                           handler:^(__unused UIAlertAction *a) {
        completion(NO);
    }]];
    [alert addAction:[UIAlertAction actionWithTitle:@"确认"
                                             style:UIAlertActionStyleDefault
                                           handler:^(__unused UIAlertAction *a) {
        completion(YES);
    }]];
    [presenter presentViewController:alert animated:YES completion:nil];
}
@end
