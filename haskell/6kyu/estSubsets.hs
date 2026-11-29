module Kata (estSubsets) where

import Data.List

estSubsets :: (Ord a) => [a] -> Integer
estSubsets xs = 2 ^ n - 1
 where
  n = length $ nub xs
