module Codewars.G964.Pureoddprime where

import Data.Char
import Data.List

onlyOddDigPrime :: Integer -> [Integer]
onlyOddDigPrime n = [genericLength xs, maximum xs, head [i | i <- [n + 1 ..], isPrime i]]
 where
  xs = [i | i <- [3 .. n], isPrime i]

isPrime n
  | n <= 2 = False
  | any ((== 0) . (n `mod`)) [2 .. ceiling $ sqrt $ fromIntegral n] = False
  | otherwise = all odd . map digitToInt $ show n
