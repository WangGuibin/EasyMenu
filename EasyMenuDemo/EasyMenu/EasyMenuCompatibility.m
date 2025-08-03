//
//  EasyMenuCompatibility.m
//  EasyMenuDemo
//
//  Created by Claude on 2025/8/3.
//

#import "EasyMenuCompatibility.h"

@implementation EasyMenuCompatibility

+ (BOOL)isEasyMenuSupported {
    if (@available(iOS 13.0, *)) {
        return YES;
    } else {
        return NO;
    }
}

+ (BOOL)isButtonTapMenuSupported {
    if (@available(iOS 14.0, *)) {
        return YES;
    } else {
        return NO;
    }
}

+ (NSString *)systemVersionInfo {
    NSProcessInfo *processInfo = [NSProcessInfo processInfo];
    NSOperatingSystemVersion version = processInfo.operatingSystemVersion;
    return [NSString stringWithFormat:@"iOS %ld.%ld.%ld", 
            (long)version.majorVersion, 
            (long)version.minorVersion, 
            (long)version.patchVersion];
}

+ (BOOL)isSystemImageAvailable:(NSString *)imageName {
    if (@available(iOS 13.0, *)) {
        UIImage *testImage = [UIImage systemImageNamed:imageName];
        return testImage != nil;
    }
    return NO;
}

+ (nullable UIImage *)safeSystemImageNamed:(NSString *)imageName {
    if (@available(iOS 13.0, *)) {
        return [UIImage systemImageNamed:imageName];
    }
    return nil;
}

@end