module PackSomeChocolates (makeChocolates) where

import Data.Maybe

makeChocolates :: Int -> Int -> Int -> Maybe Int
makeChocolates small big goal =
  case filter (\x -> let t = goal - x * 5 in even t && t <= small * 2) $ reverse [0 .. min big (goal `div` 5)] of
    [] -> Nothing
    xs -> fmap (\x -> (goal - x * 5) `div` 2) $ listToMaybe xs
