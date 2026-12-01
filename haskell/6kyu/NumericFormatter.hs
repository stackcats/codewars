module Kata.NumericFormatter (numericFormatter) where

import Data.Char

numericFormatter :: String -> String -> String
numericFormatter xs ys
  | ys == "" = go xs $ cycle "1234567890"
  | otherwise = go xs $ cycle ys

go xs [] = xs
go [] _ = []
go (x : xs) (y : ys)
  | isAlpha x = y : go xs ys
  | otherwise = x : go xs (y : ys)
