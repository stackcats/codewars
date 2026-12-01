module Padovan where

padovan :: Int -> Integer
padovan n
  | n < 3 = 1
  | otherwise = go 2 1 1 1
 where
  go i a b c
    | i == n = a
    | otherwise = go (i + 1) (b + c) a b
