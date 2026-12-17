module NumTheNums (sumOfSums) where

sumOfSums :: Integer -> Integer
sumOfSums = s . z

s n = (1 + n) * n `div` 2

z n = n * (n + 1) * (n + 2) `div` 6
