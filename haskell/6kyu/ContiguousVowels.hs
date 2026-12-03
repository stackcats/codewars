module ContiguousVowels (sortByVowels) where

import Data.Function
import Data.List
import Data.Ord

sortByVowels :: [String] -> [String]
sortByVowels = sortOn (Down . cmp)

cmp = foldl max 0 . map f . groupBy ((==) `on` isVowel)
 where
  f [] = 0
  f lst@(x : xs)
    | isVowel x = length lst
    | otherwise = 0

isVowel = (`elem` "aeiuoAEIOU")
