module Codewars.Kata.SJF where

import Data.List

type CC = Integer
type Job = CC
type Index = Int

sjf :: [Job] -> Index -> CC
sjf xs i = sum (map snd l) + snd (head r)
 where
  (l, r) = break ((== i) . fst) . sortOn snd $ zip [0 ..] xs
