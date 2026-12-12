module SimpleDiv where

solve :: Int -> Int -> Bool
solve a = all (\x -> a `mod` x == 0) . primeFactors

primeFactors = go [] 2
 where
  go fs n x
    | n > x = fs
    | x `mod` n == 0 = go (n : fs) n (x `div` n)
    | otherwise = go fs (succ n) x
