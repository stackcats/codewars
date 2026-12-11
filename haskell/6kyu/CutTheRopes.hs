module CutTheRopes (cutTheRopes) where

cutTheRopes :: [Int] -> [Int]
cutTheRopes [] = []
cutTheRopes xs = length xs : cutTheRopes ys
 where
  m = minimum xs

  ys = filter (> 0) $ map (subtract m) xs
