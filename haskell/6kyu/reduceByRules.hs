module Kata (reduceByRules) where

reduceByRules :: [Double] -> [Double -> Double -> Double] -> Double
reduceByRules xs fs = go xs $ cycle fs
 where
  go [x] _ = x
  go (a : b : rst) (f : fs) = go (f a b : rst) fs
