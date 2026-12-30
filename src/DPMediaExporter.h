#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN
@interface DPMediaExporter : NSObject
/// Saves a caller-provided, authorized media URL to Photos. No watermark/DRM bypass.
+ (void)saveAuthorizedMediaAtURL:(NSURL *)url
                      completion:(void (^)(BOOL success, NSError * _Nullable error))completion;
@end
NS_ASSUME_NONNULL_END
