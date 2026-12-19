module Solution where

import Data.List

getMatrixProduct :: (Num a) => [[a]] -> [[a]] -> Maybe [[a]]
getMatrixProduct a b
  | null a || null b = Nothing
  | length (head a) /= length b = Nothing
  | otherwise = Just [[dot row col | col <- transpose b] | row <- a]

dot :: (Num a) => [a] -> [a] -> a
dot = (sum .) . zipWith (*)
