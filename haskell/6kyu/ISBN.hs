module ISBN (toISBN13) where

import Data.Char

toISBN13 :: String -> String
toISBN13 s = t <> show (if check == 0 then 0 else 10 - check)
 where
  t = "978-" <> init s
  check = (`mod` 10) $ sum $ zipWith (*) (map digitToInt $ filter isDigit t) $ cycle [1, 3]
