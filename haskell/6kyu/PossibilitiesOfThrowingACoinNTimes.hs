module PossibilitiesOfThrowingACoinNTimes (coin) where

coin :: Int -> [String]
coin = go

go 0 = []
go 1 = ["H", "T"]
go n = map ('H' :) xs ++ map ('T' :) xs
 where
  xs = go (n - 1)
