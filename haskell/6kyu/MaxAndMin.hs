module MaxAndMin where

maxAndmin :: [Int] -> [Int] -> [Int]
maxAndmin xs ys = [maximum zs, minimum zs]
 where
  zs = [abs (x - y) | x <- xs, y <- ys]
