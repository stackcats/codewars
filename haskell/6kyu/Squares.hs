module Squares where

findSquares :: Int -> Int -> Int
findSquares a b = sum [(a - i + 1) * (b - i + 1) | i <- [1 .. min a b]]
