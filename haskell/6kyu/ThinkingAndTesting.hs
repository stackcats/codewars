module ThinkingAndTesting (testIt) where

import Data.Char
import Data.Function

testIt :: Int -> Int -> Int
testIt = (*) `on` f

f = sum . map digitToInt . show
