module SimpleRevParen where

solve :: String -> Int
solve = go 0 0
 where
  go l r []
    | odd (l + r) = -1
    | otherwise = (l + 1) `div` 2 + (r + 1) `div` 2
  go l r (x : xs)
    | x == '(' = go (l + 1) r xs
    | l == 0 = go l (r + 1) xs
    | otherwise = go (l - 1) r xs
