/*  Problem 206:
    Find the unique positive integer whose square has the form 
    1_2_3_4_5_6_7_8_9_0, where each “_” is a single digit. 
*/

#import <Foundation/Foundation.h>
#import "NumberFinder.h"

int main (int argc, const char * argv[]) {
    NSAutoreleasePool * pool = [[NSAutoreleasePool alloc] init];
    
    NumberFinder *finder = [[NumberFinder alloc] init];
    NSNumber *answer = [finder findTheNumber];
    //NSNumber *answer = [finder testMatchesFormat];
    
    NSLog(@"answer: %@", answer);
    
    [finder release];
    [answer release];
    
    [pool drain];
    return 0;
}