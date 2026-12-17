module SequenceConvergence.Kata (convergence) where

import Data.Char

convergence :: Int -> Int
convergence = go 0 1

go ct base test
  | base == test = ct
  | base < test = go ct (next base) test
  | otherwise = go (ct + 1) base (next test)

next n
  | n < 10 = n + n
  | otherwise = (+ n) $ product $ filter (/= 0) $ map digitToInt $ show n
