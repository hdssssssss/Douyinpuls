#import "DPVideoProgressView.h"

@interface DPVideoProgressView ()
@property (nonatomic, strong) UIProgressView *progressView;
@property (nonatomic, strong) UILabel *elapsedLabel;
@property (nonatomic, strong) UILabel *durationLabel;
@property (nonatomic, strong) id timeObserver;
@end

@implementation DPVideoProgressView

- (instancetype)initWithFrame:(CGRect)frame {
    if ((self = [super initWithFrame:frame])) {
        self.backgroundColor = UIColor.clearColor;
        _elapsedLabel = [self timeLabel];
        _durationLabel = [self timeLabel];
        _durationLabel.textAlignment = NSTextAlignmentRight;
        _progressView = [[UIProgressView alloc] initWithProgressViewStyle:UIProgressViewStyleDefault];
        _progressView.progressTintColor = UIColor.whiteColor;
        _progressView.trackTintColor = [UIColor colorWithWhite:1 alpha:0.28];
        [self addSubview:_elapsedLabel];
        [self addSubview:_progressView];
        [self addSubview:_durationLabel];
    }
    return self;
}

- (UILabel *)timeLabel {
    UILabel *label = [UILabel new];
    label.font = [UIFont monospacedDigitSystemFontOfSize:10 weight:UIFontWeightMedium];
    label.textColor = UIColor.whiteColor;
    label.text = @"00:00";
    return label;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    CGFloat h = 14.0, w = 42.0, gap = 7.0;
    self.elapsedLabel.frame = CGRectMake(0, 0, w, h);
    self.progressView.frame = CGRectMake(w + gap, 5, MAX(0, self.bounds.size.width - 2*w - 2*gap), 4);
    self.durationLabel.frame = CGRectMake(self.bounds.size.width - w, 0, w, h);
}

- (void)setPlayer:(AVPlayer *)player {
    [self stopObservingPlayer];
    _player = player;
    [self startObservingPlayer];
}

- (void)startObservingPlayer {
    if (!self.player || self.timeObserver) return;
    __weak typeof(self) weakSelf = self;
    CMTime interval = CMTimeMake(1, 4);
    self.timeObserver = [self.player addPeriodicTimeObserverForInterval:interval
                                                                  queue:dispatch_get_main_queue()
                                                             usingBlock:^(CMTime time) {
        __strong typeof(weakSelf) self = weakSelf;
        if (!self) return;
        double current = CMTimeGetSeconds(time);
        double total = CMTimeGetSeconds(self.player.currentItem.duration);
        if (!isfinite(current) || current < 0) current = 0;
        if (!isfinite(total) || total < 0) total = 0;
        self.elapsedLabel.text = [self formattedTime:current];
        self.durationLabel.text = [self formattedTime:total];
        self.progressView.progress = total > 0 ? (float)MIN(1.0, current / total) : 0;
    }];
}

- (NSString *)formattedTime:(double)seconds {
    NSInteger value = (NSInteger)floor(seconds);
    return [NSString stringWithFormat:@"%02ld:%02ld", (long)(value / 60), (long)(value % 60)];
}

- (void)stopObservingPlayer {
    if (self.timeObserver && self.player) {
        [self.player removeTimeObserver:self.timeObserver];
    }
    self.timeObserver = nil;
}

- (void)dealloc {
    [self stopObservingPlayer];
}
@end
