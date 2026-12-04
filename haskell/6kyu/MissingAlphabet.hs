module MissingAlphabet where

import Data.Char
import Data.List

insertMissingLetters :: [Char] -> [Char]
insertMissingLetters xs = go [] (nub xs) xs

go _ _ [] = []
go seen st (x : xs)
  | x `elem` seen = x : go seen st xs
  | otherwise = x : [toUpper c | c <- [x .. 'z'], c `notElem` st] <> go (x : seen) st xs
