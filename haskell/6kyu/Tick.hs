module Haskell.SylarDoom.Tick where

import Data.Char
import Data.List
import Data.Map qualified as Map
import Data.Maybe

interpreter :: String -> String
interpreter = go 0 mempty []

go i mp out [] = reverse out
go i mp out (x : xs) =
  case x of
    '+' -> go i (Map.insertWith (+) i 1 mp) out xs
    '*' -> go i mp ((chr (fromMaybe 0 $ i `Map.lookup` mp)) : out) xs
    '>' -> go (succ i) mp out xs
    '<' -> go (pred i) mp out xs
