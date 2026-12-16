module Codewars.Boards where

import Data.List

checkeredBoard :: Int -> String
checkeredBoard n = intercalate "\n" . take n $ cycle [row1, row2]
 where
  x = ["□", "■"]
  y = reverse x
  row1 = unwords . take n . cycle $ if even n then x else y
  row2 = unwords . take n . cycle $ if even n then y else x
