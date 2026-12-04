module Kata (ascendDescend) where

ascendDescend :: Int -> Int -> Int -> String
ascendDescend _ minBound maxBound
  | maxBound < minBound = ""
ascendDescend len minBound maxBound =
  take len $ cycle $ s
 where
  s = concatMap show $ [minBound .. maxBound] ++ [maxBound - 1, maxBound - 2 .. minBound + 1]
