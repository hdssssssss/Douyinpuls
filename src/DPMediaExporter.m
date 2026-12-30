#import "DPMediaExporter.h"
#import <Photos/Photos.h>

@implementation DPMediaExporter

+ (void)saveAuthorizedMediaAtURL:(NSURL *)url
                      completion:(void (^)(BOOL, NSError * _Nullable))completion {
    if (!url.isFileURL) {
        NSError *error = [NSError errorWithDomain:@"DouyinPlus"
                                             code:1001
                                         userInfo:@{NSLocalizedDescriptionKey:
                                             @"当前导出器只接收已下载到本地的文件 URL。"}];
        if (completion) completion(NO, error);
        return;
    }

    [PHPhotoLibrary requestAuthorizationForAccessLevel:PHAccessLevelAddOnly
                                               handler:^(PHAuthorizationStatus status) {
        if (status != PHAuthorizationStatusAuthorized &&
            status != PHAuthorizationStatusLimited) {
            NSError *error = [NSError errorWithDomain:@"DouyinPlus"
                                                 code:1002
                                             userInfo:@{NSLocalizedDescriptionKey:
                                                 @"没有获得添加到照片图库的权限。"}];
            if (completion) dispatch_async(dispatch_get_main_queue(), ^{ completion(NO, error); });
            return;
        }

        [[PHPhotoLibrary sharedPhotoLibrary] performChanges:^{
            NSString *ext = url.pathExtension.lowercaseString;
            if ([@[@"jpg", @"jpeg", @"png", @"heic", @"webp"] containsObject:ext]) {
                [PHAssetChangeRequest creationRequestForAssetFromImageAtFileURL:url];
            } else {
                [PHAssetChangeRequest creationRequestForAssetFromVideoAtFileURL:url];
            }
        } completionHandler:^(BOOL success, NSError * _Nullable error) {
            if (completion) dispatch_async(dispatch_get_main_queue(), ^{ completion(success, error); });
        }];
    }];
}
@end
