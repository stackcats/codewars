module Cycle where

import Data.List

data Direction = L | R deriving (Show, Eq)

cycleList :: (Eq a) => Direction -> [a] -> a -> Maybe a
cycleList dir xs t = case findIndex (== t) xs of
  Nothing -> Nothing
  Just i -> Just $ (xs !!) $ (i + j + size) `mod` size
   where
    j = if dir == L then (-1) else 1
    size = length xs
