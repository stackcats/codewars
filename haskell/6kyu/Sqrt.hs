module CodeWars.Sqrt where

import Prelude hiding (sqrt)

sqrtInt :: (Integral n) => n -> Either (n, n) n
sqrtInt n
  | m * m == n = Right m
  | otherwise = Left (m, m + 1)
 where
  m = head [i | i <- [0 .. n], i * i <= n && (i + 1) * (i + 1) > n]
