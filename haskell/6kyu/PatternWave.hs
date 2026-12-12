module PatternWave where

import Data.List

draw :: [Int] -> String
draw [] = ""
draw xs = intercalate "\n" $ map f [ma, ma - 1 .. 1]
 where
  ma = maximum xs
  f i = map (\x -> if x < i then '□' else '■') xs
