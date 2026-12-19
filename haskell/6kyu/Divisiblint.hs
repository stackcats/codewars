module Codewars.G964.Divisiblint where

getCount :: Int -> Int
getCount n = pred $ length $ filter (\x -> x /= 0 && n `mod` x == 0) $ map read ss
 where
  s = show n
  size = length s
  ss = [take (j - i) $ drop i s | i <- [0 .. size - 1], j <- [i + 1 .. size]]
