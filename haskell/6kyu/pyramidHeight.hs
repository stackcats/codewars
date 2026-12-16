module Kata (pyramidHeight) where

pyramidHeight :: Int -> Int
pyramidHeight = go 1

go n m
  | n * n <= m = 1 + go (n + 1) (m - n * n)
  | otherwise = 0
