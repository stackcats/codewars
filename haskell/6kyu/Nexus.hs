module CodeWars.Nexus (nexus) where

import Data.Function
import Data.List

nexus :: [(Int, Int)] -> Int
nexus = fst . minimumBy (compare `on` f)

f (r, h) = (abs $ r - h, r)
