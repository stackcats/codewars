module WordMesh (wordMesh) where

import Data.List

wordMesh :: [String] -> Maybe String
wordMesh = mesh []

mesh ans (a : b : xs)
  | common == [] = Nothing
  | otherwise = mesh (common ++ ans) (b : xs)
 where
  common = take 1 $ filter (`isPrefixOf` b) $ init $ tails a
mesh ans _ = Just $ concat $ reverse ans
