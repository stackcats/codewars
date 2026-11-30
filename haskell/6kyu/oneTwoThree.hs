module Kata (oneTwoThree) where

oneTwoThree :: Integer -> [Integer]
oneTwoThree 0 = [0, 0]
oneTwoThree n = map read [replicate d '9' ++ if r == 0 then "" else show r, replicate m '1']
 where
  m :: Int
  m = fromIntegral n
  (d, r) = m `divMod` 9
