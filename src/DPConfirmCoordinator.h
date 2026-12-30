#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN
typedef NS_ENUM(NSInteger, DPConfirmAction) {
    DPConfirmActionLike,
    DPConfirmActionFollow,
    DPConfirmActionFavorite
};

@interface DPConfirmCoordinator : NSObject
+ (void)confirmAction:(DPConfirmAction)action
         fromPresenter:(UIViewController *)presenter
            completion:(void (^)(BOOL confirmed))completion;
@end
NS_ASSUME_NONNULL_END
