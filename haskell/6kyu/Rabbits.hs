module Codewars.Kata.Rabbits (fibRabbits) where

-- | Returns the number of adult rabbits after the given months.
fibRabbits ::
  -- | number of months
  Int ->
  -- | number of offsprings per adult pair
  Integer ->
  Integer
fibRabbits n b = go 0 1 0
 where
  go ct i m
    | ct >= n = m
    | otherwise = go (ct + 1) (m * b) (m + i)
