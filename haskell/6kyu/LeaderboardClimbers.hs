module LeaderboardClimbers (leaderboardSort) where

import Data.List
import Data.List.Split

leaderboardSort :: [String] -> [String] -> [String]
leaderboardSort xs = go xs . map f
 where
  f s =
    let [name, n] = splitOn " " s
        m = if head n == '+' then tail n else n
     in (name, read m)

  go xs [] = xs
  go xs ((name, n) : ys)
    | n > 0 = go (take (len - n) l ++ [curr] ++ drop (len - n) l ++ rs) ys
    | otherwise = go (l ++ take (abs n) rs ++ [curr] ++ drop (abs n) rs) ys
   where
    (l, r) = break (== name) xs
    curr : rs = r
    len = length l
