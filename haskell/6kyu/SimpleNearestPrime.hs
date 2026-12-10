module SimpleNearestPrime where

solve :: Integer -> Integer
solve n
  | isPrime (n - x) = n - x
  | otherwise = n + x
 where
  x = head [i | i <- [0 ..], isPrime (n - i) || isPrime (n + i)]

isPrime n
  | n < 2 = False
  | n == 2 = True
  | otherwise = all ((/= 0) . (n `mod`)) [2 .. ceiling $ sqrt $ fromIntegral n]
