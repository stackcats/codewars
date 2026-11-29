module QuickCombin where

choose' :: Integer -> Integer -> Integer
choose' n k = product [n - k + 1 .. n] `div` product [1 .. k]
