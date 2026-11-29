module Codewars.G964.Stockbroker where

import Data.List
import Data.List.Split
import Text.Printf
import Text.Read
import Text.Regex.TDFA

data Side = Buy | Sell deriving (Show, Eq)

data Order = Order
  { symbol :: String
  , qty :: Double
  , price :: Double
  , side :: Side
  }
  deriving (Show, Eq)

balanceStatements :: String -> String
balanceStatements "" = "Buy: 0 Sell: 0"
balanceStatements sts = report . foldl f (0, 0, 0, []) $ splitOn ", " sts
 where
  f :: (Double, Double, Int, [String]) -> String -> (Double, Double, Int, [String])
  f (b, s, i, lst) ord =
    case parseOrder ord of
      Just (Order sym q p Buy) -> (b + q * p, s, i, lst)
      Just (Order sym q p Sell) -> (b, s + q * p, i, lst)
      Nothing -> (b, s, i + 1, (ord <> " ;") : lst)

  report (b, s, ct, lst)
    | tl == "" = hd
    | otherwise = hd <> "; " <> tl
   where
    hd = printf "Buy: %.0f Sell: %.0f" b s
    tl = case lst of
      [] -> ""
      _ -> (printf "Badly formed %d: " ct) ++ concat (reverse lst)

  parseOrder order =
    case groups of
      [sym, qStr, pStr, sStr] -> do
        q <- readMaybe qStr
        p <- readMaybe pStr
        s <- case sStr of
          "B" -> Just Buy
          "S" -> Just Sell
          _ -> Nothing
        return (Order sym q p s)
      _ -> Nothing
   where
    pattern = "^([A-Z0-9.]+)[[:space:]]+([0-9]+)[[:space:]]+([0-9]+\\.[0-9]+)[[:space:]]+([BS])$"
    (_, _, _, groups) = order =~ pattern :: (String, String, String, [String])
