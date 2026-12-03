module Palindrome where

palindrome :: Integer -> Maybe Bool
palindrome n
  | n < 0 = Nothing
  | n < 10 = Just False
  | otherwise = Just $ f $ show n

f s
  | length s < 2 = False
  | reverse s == s = True
  | otherwise = f (tail s) || f (init s)
