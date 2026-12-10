module VowelBack where

import Data.Char

vowelBack :: String -> String
vowelBack = map f
 where
  f 'c' = 'b'
  f 'o' = 'n'
  f 'd' = 'a'
  f 'e' = 'a'
  f c
    | t `elem` "code" = c
    | otherwise = t
   where
    t = if c `elem` "aeiou" then move c (-5) else move c 9

move c ct = chr $ (ord c - ord 'a' + ct + 26) `mod` 26 + ord 'a'
