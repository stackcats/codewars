module BirdCode where

import Data.Char
import Data.List.Split

birdCode :: [String] -> [String]
birdCode = map (map toUpper . convert)

convert s =
  case splitOneOf "- " s of
    [a] -> take 4 a
    [a, b] -> take 2 a ++ take 2 b
    [a, b, c] -> take 1 a ++ take 1 b ++ take 2 c
    xs@[a, b, c, d] -> map head xs
