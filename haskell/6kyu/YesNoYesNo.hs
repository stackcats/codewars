module YesNoYesNo (yesNo) where

import Data.List.Split

yesNo :: [a] -> [a]
yesNo = go True

go _ [] = []
go _ [a] = [a]
go isFst xs
  | isFst = ls <> go nextFst rs
  | otherwise = rs <> go nextFst ls
 where
  (ls', rs') = foldl f ([], []) $ chunksOf 2 xs
  ls = reverse ls'
  rs = reverse rs'
  nextFst = isFst == even (length xs)

  f (ls, rs) [l, r] = (l : ls, r : rs)
  f (ls, rs) [l] = (l : ls, rs)
