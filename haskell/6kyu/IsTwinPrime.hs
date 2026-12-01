module Codewars.IsTwinPrime (isTwinPrime) where

isTwinPrime :: Integer -> Bool
isTwinPrime n = isPrime n && (isPrime (n - 2) || isPrime (n + 2))

isPrime n
  | n < 2 = False
  | n == 2 = True
  | otherwise = all ((/= 0) . (n `mod`)) [2 .. ceiling $ sqrt $ fromIntegral n]
