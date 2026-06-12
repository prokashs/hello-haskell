module Main where

import Test.Hspec
import qualified Data.Vector as V
import Lib (greet)
import VectorSearch (binarySearch) -- Imports your new module

main :: IO ()
main = hspec $ do
  describe "greet" $ do
    it "greets a name" $ do
      greet "World" `shouldBe` "Hello, World!"

  describe "Vector Binary Search" $ do
    it "finds an element in a sorted vector" $ do
      let vec = V.fromList [1, 3, 5, 7, 9, 11, 13, 15]
      binarySearch vec 7 `shouldBe` Just 3

    it "returns Nothing if the element is missing" $ do
      let vec = V.fromList [1, 3, 5, 7, 9, 11, 13, 15]
      binarySearch vec 4 `shouldBe` Nothing

    it "finds the boundary elements" $ do
      let vec = V.fromList [1, 3, 5, 7, 9, 11, 13, 15]
      binarySearch vec 1 `shouldBe` Just 0
      binarySearch vec 15 `shouldBe` Just 7