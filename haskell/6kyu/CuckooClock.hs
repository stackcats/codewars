module CuckooClock where

import Data.List.Split
import Text.Printf

cuckooClock :: String -> Int -> String
cuckooClock initialTime target = go hh' mm' target
 where
  [hh, mm] = map read $ splitOn ":" initialTime
  (hh', mm')
    | mm == 0 = (hh, 0)
    | mm <= 15 = (hh, 15)
    | mm <= 30 = (hh, 30)
    | mm <= 45 = (hh, 45)
    | otherwise = (add1 hh, 0)

  go :: Int -> Int -> Int -> String
  go h m ct
    | ct == 1 || m == 0 && ct <= h = printf "%02d:%02d" h m
    | m == 0 = go h 15 (ct - h)
    | m == 15 = go h 30 (ct - 1)
    | m == 30 = go h 45 (ct - 1)
    | m == 45 = go (add1 h) 0 (ct - 1)

  add1 h = if h + 1 > 12 then 1 else h + 1
