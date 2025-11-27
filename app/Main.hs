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

  putStrLn "Normalized text:"
  putStrLn normalizedText
