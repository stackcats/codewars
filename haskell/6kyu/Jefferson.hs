module Jefferson where

shortestArrang :: Int -> [Int]
shortestArrang n = case [i | i <- [2 .. n], (n - aux i) `mod` i == 0] of
  [] -> [-1]
  (i : _) -> reverse $ take i $ [(n - aux i) `div` i ..]

aux n = (1 + m) * m `div` 2
 where
  m = n - 1
