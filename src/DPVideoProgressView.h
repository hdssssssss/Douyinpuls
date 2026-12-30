#import <UIKit/UIKit.h>
#import <AVFoundation/AVFoundation.h>

NS_ASSUME_NONNULL_BEGIN
@interface DPVideoProgressView : UIView
@property (nonatomic, strong, nullable) AVPlayer *player;
- (void)startObservingPlayer;
- (void)stopObservingPlayer;
@end
NS_ASSUME_NONNULL_END
