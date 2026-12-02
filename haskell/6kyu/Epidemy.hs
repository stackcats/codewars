module Codewars.G964.Epidemy where

epidemic :: Int -> Int -> Double -> Double -> Double -> Double -> Int
epidemic tm n s0 i0 b a = go i0 n s0 i0
 where
  dt :: Double
  dt = fromIntegral tm / fromIntegral n

  go ans 0 _ _ = floor ans
  go ans ct s i = go (max ans i) (ct - 1) s' i'
   where
    s' = s - dt * b * s * i
    i' = i + dt * (b * s * i - a * i)
