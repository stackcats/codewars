module Haskell.SylarDoom.MiniBitMove where

interpreter :: String -> String -> String
interpreter tape array = go (cycle tape) array
 where
  go _ [] = []
  go ('1' : xs) (y : ys) = go xs $ flip y : ys
  go (_ : xs) (y : ys) = y : go xs ys

  flip '1' = '0'
  flip '0' = '1'
