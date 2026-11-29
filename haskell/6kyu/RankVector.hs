module RankVector where

import Data.List
import Data.Maybe
import Data.Ord

ranks :: (Eq a, Ord a) => [a] -> [Int]
ranks xs = map (fromJust . flip lookup ys) xs
 where
  ys = flip zip [1 ..] $ sortOn Down xs
