module PellNumbers (pell) where

pell :: Int -> Integer
pell = go 0 1

go a b 0 = a
go a b ct = go b (2 * b + a) (ct - 1)
