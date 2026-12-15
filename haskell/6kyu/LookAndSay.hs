module LookAndSay (lookAndSaySequence) where

import Data.List
import Text.Printf

lookAndSaySequence :: String -> Int -> String
lookAndSaySequence start 1 = start
lookAndSaySequence start n = lookAndSaySequence next (n - 1)
 where
  next = concatMap f $ group start

  f xs = printf "%d%c" (length xs) (head xs)
