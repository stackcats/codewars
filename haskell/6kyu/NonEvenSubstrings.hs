module NonEvenSubstrings where

import Data.List.Split

solve :: String -> Int
solve xs = length $ filter (odd . read) $ concatMap (\x -> divvy x 1 xs) [1 .. length xs]
