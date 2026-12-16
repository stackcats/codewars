module Codewars.Exercise.Lucas where

lucasnum :: Int -> Integer
lucasnum n
  | n > 0 = go 2 1 n
  | otherwise = (-1) ^ (-n) * go 2 1 (-n)

go a b 0 = a
go a b ct = go b (a + b) (ct - 1)
