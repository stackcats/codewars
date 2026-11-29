module IndexEqualsValue (indexEqualsValue) where

import Data.Array.Unboxed
import Data.List
import Data.Maybe

indexEqualsValue :: UArray Int Int -> Int
indexEqualsValue = fromMaybe (-1) . fmap fst . find (uncurry (==)) . assocs
