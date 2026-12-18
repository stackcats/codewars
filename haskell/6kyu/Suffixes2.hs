module Codewars.Exercise.Suffixes where

import Data.List

stringSuffix :: String -> Int
stringSuffix s = sum $ map f xs
 where
  xs = init $ tails s

  f = length . takeWhile (uncurry (==)) . zip s
