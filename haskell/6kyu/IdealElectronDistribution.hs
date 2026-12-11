module IdealElectronDistribution where

atomicNumber :: Int -> [Int]
atomicNumber = go 1

go i n
  | n > 0 = m : go (succ i) (n - m)
  | otherwise = []
 where
  m = min (2 * i ^ 2) n
