module TextProcessor where

import Data.Char (isAlphaNum, toLower)
import qualified Data.Set as Set
import Data.List (sort)

type Symbol = Char
type Word = String
type Sentence = String
type Punctuation = Char

normalizeText :: String -> String
normalizeText = unwords . words


splitIntoSentences :: String -> [Sentence]
splitIntoSentences = go [] where
  sentenceEnders = ".!?"
  go acc [] = if null acc then [] else [reverse acc]
  go acc (x:xs)
    | x `elem` sentenceEnders = let s = reverse (x:acc) in s : go [] xs
    | otherwise               = go (x:acc) xs

isQuestion :: Sentence -> Bool
isQuestion sentence = case reverse sentence of
    ('?':_) -> True
    _ -> False
