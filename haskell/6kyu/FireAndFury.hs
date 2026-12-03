module FireAndFury (fireAndFury) where

import Data.Char
import Data.List

fireAndFury :: String -> String
fireAndFury s
  | any (`notElem` "EFIRUY") s = "Fake tweet."
fireAndFury s = case unwords . map f . group $ go s of
  "" -> "Fake tweet."
  t -> t
 where
  f xs@(x : _) = case x of
    "FIRE" -> fires n
    "FURY" -> furies n
   where
    n = length xs

fires n = cap $ intercalate " and " (replicate n "you") <> " are fired!"

furies 1 = "I am furious."
furies n = "I am " <> (unwords $ replicate (n - 1) "really") <> " furious."

cap (x : xs) = toUpper x : xs

go [] = []
go s
  | "FIRE" `isPrefixOf` s = "FIRE" : go (drop 4 s)
  | "FURY" `isPrefixOf` s = "FURY" : go (drop 4 s)
  | otherwise = go $ drop 1 s
