module StrongestEven (strongestEven) where

import Data.Bits

strongestEven :: Int -> Int -> Int
strongestEven a = go
 where
  go n
    | next < a = n
    | otherwise = go next
   where
    next = n .&. (n - 1)
