module PrimeString (primeString) where

import Data.List

primeString :: String -> Bool
primeString s = not $ any check [take i s | i <- [1 .. size `div` 2]]
 where
  size = length s
  check t = take size (cycle t) == s
