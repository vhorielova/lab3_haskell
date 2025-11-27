module TextProcessor (normalizeText) where

import Data.Char (isAlphaNum, toLower)
import qualified Data.Set as Set
import Data.List (sort)

type Symbol = Char
type Word = String
type Sentence = String
type Punctuation = Char

normalizeText :: String -> String
normalizeText = unwords . words
