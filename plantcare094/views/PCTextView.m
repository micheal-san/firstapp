//
//  PCTextView.m

#import "PCTextView.h"

@interface PCTextView ()

@property (nonatomic, strong) UILabel *rnLbPlaceholder; // 用于显示占位文字的 UILabel

@end

@implementation PCTextView

- (instancetype)initWithFrame:(CGRect)frame {
    self = [super initWithFrame:frame];
    if (self) {
        [self setupPlaceholder];
    }
    return self;
}

- (void)setText:(NSString *)text {
    super.text = text;
    if (text.length > 0) {
        _rnLbPlaceholder.hidden = YES;
    }
}

- (void)setupPlaceholder {
    // 初始化 placeholderLabel
    _rnLbPlaceholder = [[UILabel alloc] init];
    _rnLbPlaceholder.textColor = [UIColor lightGrayColor]; // 默认颜色
    _rnLbPlaceholder.numberOfLines = 0;
    _rnLbPlaceholder.userInteractionEnabled = NO;
    [self addSubview:_rnLbPlaceholder];
    
    // 监听文字变化
    [[NSNotificationCenter defaultCenter] addObserver:self
                                             selector:@selector(textDidChange:)
                                                 name:UITextViewTextDidChangeNotification
                                               object:self];
}

- (void)setPlaceholder:(NSString *)placeholder {
    _placeholder = placeholder;
    _rnLbPlaceholder.text = placeholder;
    [self updatePlaceholderVisibility];
    [self setNeedsLayout];
}

- (void)setPlaceholderColor:(UIColor *)placeholderColor {
    _rnLbPlaceholder = placeholderColor;
    _rnLbPlaceholder.textColor = placeholderColor;
}

- (void)layoutSubviews {
    [super layoutSubviews];
    
    // 调整 placeholderLabel 的 frame
    CGFloat leftPadding = self.textContainer.lineFragmentPadding + self.textContainerInset.left;
    CGFloat topPadding = self.textContainerInset.top;
    
    _rnLbPlaceholder.frame = CGRectMake(leftPadding, topPadding,
                                        self.bounds.size.width - 2 * leftPadding,
                                        self.bounds.size.height - 2 * topPadding);
    [_rnLbPlaceholder sizeToFit]; // 自适应高度
}

- (void)textDidChange:(NSNotification *)notification {
    [self updatePlaceholderVisibility];
}

- (void)updatePlaceholderVisibility {
    _rnLbPlaceholder.hidden = (self.text.length > 0);
}

- (void)dealloc {
    [[NSNotificationCenter defaultCenter] removeObserver:self];
}

@end
