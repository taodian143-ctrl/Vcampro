#import <Foundation/Foundation.h>
static NSString * const kPrefs = @"/var/mobile/Library/Preferences/com.vcampro.tweak.plist";
%ctor { @autoreleasepool { NSDictionary *p=[NSDictionary dictionaryWithContentsOfFile:kPrefs] ?: @{}; NSLog(@"[VCamPro] dev preferences loaded; enabled=%@",p[@"Enabled"]); } }
