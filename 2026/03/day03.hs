module Main where

import Data.List (elemIndices, tails)

main :: IO ()
main = do
	pattern <- lines <$> getContents
	let	starts = map (\r -> elemIndices '#' r) pattern
		hor = map (\r -> [(x, y) | (x:rest) <- tails r, y <- rest]) starts
		pts = zipWith (\y r -> map (\(tr, tl) -> (y, tl - tr, (tr, tl))) r) [0..] hor >>= \x -> x
		squares = filter (\(y, l, e) -> any (\(y2, l2, e2) -> (y + l, l, e) == (y2, l2, e2)) pts) pts
	--print pts
	--print squares
	print (length squares)
