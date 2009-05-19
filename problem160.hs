module Main where
factorial n = if n > 0 then n * factorial (n-1) else 1

main = print(show (factorial 1000000000000))

{-  TOO SLOW: Answer was never found. IIRC the program excedded the
    maximum stack depth -}
