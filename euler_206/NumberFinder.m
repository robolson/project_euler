/*  Problem 206:
    Find the unique positive integer whose square has the form 
    1_2_3_4_5_6_7_8_9_0, where each “_” is a single digit. 
    
    Solution: 1389019170
*/

#import "NumberFinder.h"

@implementation NumberFinder

- (id)init
{
    [super init];
    //char numsArray[] = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'};
    return self;
}

- (long)findTheNumber
{
    // Answer will be between 1,010,101,010 and 1,414,213,562
    long winningNumber, i;

    for(i = 1010101010L; i < 1414213562L; i++) {
        //  if (i % 100000 == 0)
        //    printf("%d\n", i);

        if ([self matchesFormat2:(unsigned long long)i * i]) {
            winningNumber = i;
            break;
        }
    }
    
    return winningNumber;
}

- (BOOL)matchesFormat:(unsigned long long)exponent 
{    
    char numsArray[] = {'0', '1', '2', '3', '4', '5', '6', '7', '8', '9'};

    NSString *str = [[NSString alloc] initWithFormat:@"%qu", exponent];
    
    if ([str characterAtIndex:2] != numsArray[2]
        || [str characterAtIndex:4] != numsArray[3]
        || [str characterAtIndex:6] != numsArray[4]
        || [str characterAtIndex:8] != numsArray[5]
        || [str characterAtIndex:10] != numsArray[6]
        || [str characterAtIndex:12] != numsArray[7]
        || [str characterAtIndex:14] != numsArray[8]
        || [str characterAtIndex:16] != numsArray[9]
        || [str characterAtIndex:18] != numsArray[0]
        || [str characterAtIndex:0] != numsArray[1])    // this check is last because it is a given
    {
        [str release];
        str = nil;
        return false;
    }
    
    NSLog(@"Answer found! %@", str);
    
    [str release];
    str = nil;
    return true;
}

- (BOOL)matchesFormat2:(unsigned long long)exponent
{
    if (exponent % 10 != 0) {
        return false;
    } else {
        exponent /= 100;
    }
    
    int i;
    for(i = 9; i > 0; i--) {
        if (exponent % 10 != i) {
            return false;
        } else {
            exponent /= 100;
        }
    }
    
    return true;
}


- (NSNumber *)testMatchesFormat
{
    NSNumber *winningNumber = [NSNumber numberWithInt:42];
    unsigned long long exponent = 1020304050607080900ULL;
    if ([self matchesFormat:exponent]) {
        NSLog(@"MATCH FOUND");
    }
    
    return winningNumber;
}
@end
