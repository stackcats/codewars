module Codewars.Kata.ModSys (fromNb2Str) where

import Data.List

fromNb2Str :: Integer -> [Integer] -> String
fromNb2Str n xs
  | product xs < n = "Not applicable"
  | any (\(x, y) -> gcd x y /= 1) [(x, y) | x <- xs, y <- xs, x /= y] = "Not applicable"
  | otherwise = "-" <> intercalate "--" (map (show . (n `mod`)) xs) <> "-"
