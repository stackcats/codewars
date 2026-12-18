module ParityBit (parityBit) where

parityBit :: String -> String
parityBit = unwords . map f . words

f s
  | even ones && x == '0' = t
  | odd ones && x == '1' = t
  | otherwise = "error"
 where
  t = init s
  ones = length $ filter (== '1') t
  x = last s
