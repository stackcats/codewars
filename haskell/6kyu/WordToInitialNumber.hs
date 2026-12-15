module WordToInitialNumber (convert) where

import Data.Char
import Data.Map qualified as Map

convert :: String -> Int
convert = foldl (\acc x -> acc * 10 + x) 0 . go (1 : 0 : [2 ..]) mempty . map toLower

go _ _ "" = []
go (x : xs) mp (s : ss) = case Map.lookup s mp of
  Nothing -> x : go xs (Map.insert s x mp) ss
  Just y -> y : go (x : xs) mp ss
