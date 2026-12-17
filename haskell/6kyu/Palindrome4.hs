module Palindrome where

import Data.List

palindrome :: Int -> Maybe Int
palindrome n
  | n < 0 = Nothing
  | otherwise = Just $ go $ show n

go s = length $ filter isPal [slice i j s | i <- [0 .. size - 1], j <- [i + 1 .. size - 1]]
 where
  size = length s

slice i j = take (j - i + 1) . drop i

isPal s
  | length s < 2 = False
  -- \| head s == '0' = False
  | otherwise = s == reverse s
