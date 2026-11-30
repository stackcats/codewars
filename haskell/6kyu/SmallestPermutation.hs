module SmallestPermutation (minPermutation) where

import Data.List

minPermutation :: Int -> Int
minPermutation 0 = 0
minPermutation n = m * sign
 where
  sign = if n < 0 then (-1) else 1
  (l, r) = break (/= '0') . sort . show $ abs n

  m = case (l, r) of
    ([], r) -> read r
    (l, []) -> read l
    (l, r) -> read $ head r : l <> tail r
