module OptimizeThis where

digitSum :: Integer -> Integer
digitSum = go 0

go ans n
  | n == 0 = ans
  | otherwise = go (ans + (m `div` 10 `div` 10) + (m `div` 10 `mod` 10) + m `mod` 10) d
 where
  (d, m) = n `divMod` 1000
