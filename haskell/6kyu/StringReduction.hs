module StringReduction where

import Data.List

solve :: String -> String -> Int
solve xs ys
  | sort (xs \\ zs) == sort ys = length zs
  | otherwise = 0
 where
  zs = xs \\ ys
