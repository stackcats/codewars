module NotPrimes where

notPrimes :: Int -> Int -> [Int]
notPrimes a b = filter f [a .. b - 1]
 where
  f n
    | isPrime n = False
    | otherwise = all (`elem` "2357") (show n)

isPrime n
  | n < 2 = False
  | n == 2 = True
  | otherwise = all ((/= 0) . (n `mod`)) [2 .. ceiling . sqrt $ fromIntegral n]
