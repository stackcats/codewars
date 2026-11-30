module Isomorph.Kata (isomorph) where

isomorph :: String -> String -> Bool
isomorph s1 s2
  | length s1 /= length s2 = False
  | otherwise = go (zip s1 s2) && go (zip s2 s1)
  where
    go [] = True
    go ((a, b):rst) = 
      case lookup a rst of
        Nothing -> go rst
        Just c -> if c == b then go rst else False
