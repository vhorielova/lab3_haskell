module Main where

import System.IO (readFile)

import qualified TextProcessor ()

main :: IO ()
main = do
  let filename = "funktsionalne_programuvannia.txt"
  text <- readFile filename
  putStrln "Enter the length of words: "

  let lengthStr = getLine
  let lengthInt = read lengthStr :: Int

  let normalizedText = TextProcessor.normalizeText text
  