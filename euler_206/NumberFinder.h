#import <Foundation/Foundation.h>

@interface NumberFinder : NSObject {
    //char* numsArray;
}

- (long)findTheNumber;
- (BOOL)matchesFormat:(unsigned long long)exponent;
- (BOOL)matchesFormat2:(unsigned long long)exponent;
- (NSNumber *)testMatchesFormat;

@end