module GettingMAD (gettingMAD) where

gettingMAD :: [Int] -> Int
gettingMAD [_] = maxBound
gettingMAD (x : xs) = min y $ gettingMAD xs
 where
  y = minimum $ map (abs . subtract x) xs
