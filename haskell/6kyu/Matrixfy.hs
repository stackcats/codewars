module Matrixfy where

import Data.List.Split

matrixfy :: String -> Either String [[Char]]
matrixfy "" = Left "name must be at least one letter"
matrixfy s = Right $ chunksOf n (s <> dots)
 where
  n = ceiling $ sqrt $ fromIntegral $ length s
  dots = replicate (n ^ 2 - length s) '.'
