module MostProfit (profit) where

profit :: [Int] -> Int
profit [] = 0
profit [_] = 0
profit (x : xs) = y + profit xs
 where
  y = max 0 $ maximum xs - x
