module Codewars.Kata.MultiplesRedux where

solution :: Integer -> Integer
solution t = go n 3 + go n 5 - go n 15
 where
  n = t - 1

go n m = (m + x) * ct `div` 2
 where
  x = find n m
  ct = (x - m) `div` m + 1

find n m = n `div` m * m
