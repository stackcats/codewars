module TheWheat where

import Data.List
import Data.Map qualified as Map

wheatFromChaff :: [Int] -> [Int]
wheatFromChaff xs = map snd . sortOn fst . Map.toList $ go 1 (Map.size mp) mp
 where
  mp = Map.fromList $ zip [1 ..] xs

  go i j mp
    | i > j = mp
    | mp Map.! i < 0 = go (i + 1) j mp
    | mp Map.! j > 0 = go i (j - 1) mp
    | otherwise =
        go (i + 1) (j - 1) $ swap mp i j

  swap mp i j = Map.insert i (mp Map.! j) $ Map.insert j (mp Map.! i) mp
