module AssembleString (assembleString) where

import Data.Bool

assembleString :: [[Char]] -> [Char]
assembleString [] = ""
assembleString xs = map (\c -> bool c '#' (c == '*')) $ foldl1 merge xs

merge [] [] = []
merge (x : xs) (y : ys)
  | x /= '*' = x : merge xs ys
  | otherwise = y : merge xs ys
