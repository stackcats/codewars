module Palindrome where

import Data.List

palindrome :: Int -> Maybe Int
palindrome n
  | n < 0 = Nothing
  | isPal n = Just n
  | (n - l) < (r - n) = Just l
  | otherwise = Just r
 where
  l = until isPal pred $ max 11 $ n - 1
  r = until isPal succ $ max 10 $ n + 1

isPal :: Int -> Bool
isPal n
  | n < 10 = False
  | otherwise = ((==) <$> reverse <*> id) $ show n
