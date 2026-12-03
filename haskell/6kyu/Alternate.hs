module Codewars.Kata.Alternate where

import Data.List

combine :: [[a]] -> [a]
combine = concat . transpose
