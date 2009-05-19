fiblist = 0 : 1 : (zipWith (+) fiblist (tail fiblist))

-- To find the number of digits in a number:
-- Take the log base 10 of the number and take the integer part and add 1
digitCount d = ceiling (logBase 10 d)

firstWith1T = findIndex digitCount fiblist

