module Main where
import Data.Array

onesCounts = [0, 3, 3, 5, 4, 4, 3, 5, 5, 4, 3, 6, 6, 8, 8, 7, 7, 9, 8, 8]
ones = listArray (0,19) onesCounts
tens = listArray (0,9) [0, 3, 6, 6, 5, 5, 5, 7, 6, 6]

numAsWord n | n == 1000         = length "onethousand"
            | n < 20            = ones ! n
            | n < 100           = tens ! (div n 10) + numAsWord (mod n 10)
            | (mod n 100) == 0  = ones ! (div n 100) + (length "hundred")
            | n < 1000          = ones ! (div n 100) + (length "hundredand") + numAsWord (mod n 100)
            | otherwise         = 0

main = putStrLn (show (sum (map numAsWord [1..1000])))
