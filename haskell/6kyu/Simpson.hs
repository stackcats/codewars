module Codewars.G964.Simpson where

simpson :: Int -> Double
simpson = integral 0 pi ((* 1.5) . (^ 3) . sin)

integral a b f n = (/ 3) . (* h) . (+ f a) . (+ f b) . sum . map g $ [1 .. n - 1]
 where
  h = (b - a) / fromIntegral n
  g x = (if odd x then (* 4) else (* 2)) . f . (+ a) . (* h) $ fromIntegral x
