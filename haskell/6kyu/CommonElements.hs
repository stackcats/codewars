module CommonElements where

import Data.List

common :: [Int] -> [Int] -> [Int] -> Int
common xs ys zs = sum $ foldl1 intersect [xs, ys, zs]
