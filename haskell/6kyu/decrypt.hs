module Kata (decrypt) where

import Data.List
import Data.Maybe

decrypt :: String -> String
decrypt testKey = concatMap (show . fromMaybe 0 . flip lookup ys) ['a'..'z']
  where
    ys = map (\xs -> (head xs, length xs)) . group $ sort testKey
