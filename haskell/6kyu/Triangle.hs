module Triangle where

cumulativeTriangle :: Integer -> Integer
cumulativeTriangle n = total n - total (n - 1)

total n = (1 + m) * m `div` 2
 where
  m = (1 + n) * n `div` 2
