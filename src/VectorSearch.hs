module VectorSearch (binarySearch) where

import qualified Data.Vector as V

-- | Returns the index of the element if found, otherwise Nothing
binarySearch :: Ord a => V.Vector a -> a -> Maybe Int
binarySearch vec target = search 0 (V.length vec - 1)
  where
    search low high
      | low > high = Nothing
      | otherwise =
          let mid = low + (high - low) `div` 2
              midVal = vec V.! mid
          in case compare target midVal of
               LT -> search low (mid - 1)
               GT -> search (mid + 1) high
               EQ -> Just mid