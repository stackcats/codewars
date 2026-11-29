module Codewars.Kata.Pentabonacci where

import Data.List

countOddPentaFib :: Int -> Int
countOddPentaFib n = length . nub . filter odd . snd $ until stop next (0, [0])
 where
  stop = (== n) . fst
  next (x, lst) = (y, f y lst)
   where
    y = x + 1

f n lst = case n of
  0 -> [0]
  1 -> 1 : lst
  2 -> 1 : lst
  3 -> 2 : lst
  4 -> 4 : lst
  _ -> (sum $ take 5 lst) : lst
