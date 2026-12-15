module LoneliestCharacter (loneliest) where

import Data.List
import Text.Regex.PCRE

loneliest :: String -> [Char]
loneliest s = concatMap (filter (/= ' ')) $ filter ((== ma) . length) xs
 where
  xs = go . dropWhileEnd (== ' ') $ dropWhile (== ' ') s
  ma = maximum $ map length xs

go s =
  [ pre ++ post
  | [_, pre, post] <- (s =~ "( *[a-z])(?=( *))" :: [[String]])
  ]
