module Sum where

sequenceSum :: Integer -> Integer -> Integer -> Integer
sequenceSum start end step
  | start < end && step < 0 = 0
  | start > end && step > 0 = 0
  | otherwise = (start + start + d * step) * (d + 1) `div` 2
    where
      (d, m) = (max start end - min start end) `divMod` (abs step)
