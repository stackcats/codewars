module Codewars.Exercise.Powers where

import Data.Function
import Data.Word

type Power = (Word, Word)

comparePowers :: Power -> Power -> Ordering
comparePowers = compare `on` f
 where
  f :: Power -> Double
  f (a, b) = (fromIntegral b) * log (fromIntegral a)
