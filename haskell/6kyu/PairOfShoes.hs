module PairOfShoes (pairOfShoes) where

import Data.List

pairOfShoes :: [[Int]] -> Bool
pairOfShoes xs = f l == f r

  where
    (l, r) = partition ((== 0) . head) xs
    f = sort . map (head . tail)
