#import <Foundation/Foundation.h>

@interface NumberFinder : NSObject {
    //char* numsArray;
}

- (NSNumber *)findTheNumber;
- (NSNumber *)testMatchesFormat;
- (BOOL)matchesFormat:(unsigned long long)exponent;

@end