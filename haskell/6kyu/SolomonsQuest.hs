module SolomonsQuest (solomonsQuest) where

solomonsQuest :: [(Int, Int, Int)] -> (Int, Int)
solomonsQuest xs = let (y, x, _) = foldl f (0, 0, 0) xs in (x, y)
 where
  f (y, x, layer) (t, dir, dis) =
    case dir of
      0 -> (y + d, x, l)
      1 -> (y, x + d, l)
      2 -> (y - d, x, l)
      3 -> (y, x - d, l)
   where
    l = layer + t
    d = 2 ^ l * dis
