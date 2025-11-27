module TextProcessor where

import Data.Char (isAlphaNum, toLower, isSpace)
import qualified Data.Set as Set

type Symbol = Char
type WordT = String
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

isWordChar :: Char -> Bool
isWordChar c = isAlphaNum c || c == '\'' || c == '-'

removePunctuation :: String -> String
removePunctuation = map (\c -> if isWordChar c || isSpace c then c else ' ')

splitIntoWords :: Sentence -> [WordT]
splitIntoWords sentence = go sentence where
    go []  = []
    go xs = case dropWhile (not . isWordChar) xs of
        [] -> []
        ys -> let (word, rest) = span isWordChar ys
            in word : go rest

uniqueWordsOfLengthFromSentences :: [Sentence] -> Int -> [WordT]
uniqueWordsOfLengthFromSentences sentences len = 
    let wordsList = concatMap (splitIntoWords . removePunctuation) sentences
        lowered = map (map toLower) wordsList
        filtered = filter ((== len) . length) lowered
    in Set.toList $ Set.fromList filtered