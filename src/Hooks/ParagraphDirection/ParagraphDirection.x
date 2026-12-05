#import <UIKit/UIKit.h>
#import <objc/runtime.h>
#import "Core/BHTSettings.h"

%group DefaultParagraphDirection
%hook NSParagraphStyle

+ (NSWritingDirection)_defaultWritingDirection {
    return NSWritingDirectionLeftToRight;
}

%end
%end

%group LanguageParagraphDirection
%hook NSParagraphStyle

+ (NSWritingDirection)defaultWritingDirectionForLanguage:(NSString*)language {
    return NSWritingDirectionLeftToRight;
}

%end
%end

%ctor {
    if (![BHTSettings boolForKey:@"disable_rtl"]) {
        return;
    }

    Class paragraphStyle = NSParagraphStyle.class;
    if (class_getClassMethod(paragraphStyle, @selector(_defaultWritingDirection))) {
        %init(DefaultParagraphDirection);
    }
    if (class_getClassMethod(paragraphStyle, @selector(defaultWritingDirectionForLanguage:))) {
        %init(LanguageParagraphDirection);
    }
}
