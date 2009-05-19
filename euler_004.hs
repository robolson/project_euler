findPal = maximum [ a*b | a <- [100..999], b <- [100..999], isPal (a*b) ] where isPal x = reverse (show x) == show x

main = putStrLn (show findPal)
