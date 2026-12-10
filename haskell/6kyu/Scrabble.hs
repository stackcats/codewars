module Codewars.Kata.Scrabble where

import Data.Char
import Data.Function
import Data.List

getBestWord :: [Int] -> [String] -> Int
getBestWord ps = fst . maximumBy (compare `on` snd) . reverse . zip [0 ..] . map f
 where
  f = sum . map ((ps !!) . (subtract 65) . ord)
