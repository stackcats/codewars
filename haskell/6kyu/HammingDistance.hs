module HammingDistance (hammingDistance) where

import Data.Bits

hammingDistance :: Int -> Int -> Int
hammingDistance = (popCount .) . xor
