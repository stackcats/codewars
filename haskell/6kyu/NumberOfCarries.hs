module NumberOfCarries (numberOfCarries) where

numberOfCarries :: Int -> Int -> Int
numberOfCarries a b = go 0 0 a b
 where
  go ct _ 0 0 = ct
  go ct p a b
    | p + a `mod` 10 + b `mod` 10 >= 10 = go (ct + 1) 1 (a `div` 10) (b `div` 10)
    | otherwise = go ct 0 (a `div` 10) (b `div` 10)
