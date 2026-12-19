module Fraction (Fraction, fraction) where

data Fraction = Fraction Integer Integer

fraction :: Integer -> Integer -> Fraction
fraction a b = Fraction (a `div` g) (b `div` g)
 where
  g = gcd a b

instance Eq Fraction where
  Fraction a b == Fraction c d = a * d == b * c

instance Show Fraction where
  show (Fraction a b) = show a <> "/" <> show b

instance Num Fraction where
  (+) (Fraction n1 d1) (Fraction n2 d2) = fraction (n1 * d2 + n2 * d1) (d1 * d2)
  (*) = undefined
  negate = undefined
  abs = undefined
  signum = undefined
  fromInteger = undefined
