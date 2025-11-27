module Main where

import System.IO (readFile)

import TextProcessor

main :: IO ()
main = do
  let filename = "funktsionalne_programuvannia.txt"
  text <- readFile filename

  putStrLn "Enter the length of words: "
  lengthStr <- getLine
  let lengthInt = read lengthStr :: Int

  let normalizedText = normalizeText text
  let sentences = splitIntoSentences normalizedText
  let questions = filter isQuestion sentences
  let results = uniqueWordsOfLengthFromSentences questions lengthInt

  if null results
    then putStrLn $ "No words of length " ++ show lengthInt ++ " found in question sentences."
    else do
      putStrLn $ "Unique words of length " ++ show lengthInt
      mapM_ putStrLn results

  putStrLn "Questions:"
  mapM_ putStrLn questions
