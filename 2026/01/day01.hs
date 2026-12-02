module Main where

import Data.List (group, foldl', sort, sortOn)

main :: IO ()
main = do
	nums <- lines <$> getContents
	let	sorted = sort nums
		grouped = group sorted
		mapped = map (\g -> (read (head g) :: Integer, length g)) grouped
		sorted2 = sortOn (\(_, c) -> c) mapped
		bot3 = map (\(n, _) -> n) (take 3 sorted2)
		top3 = map (\(n, _) -> n) (take 3 (reverse sorted2))
		products = map (\r -> foldl' (*) 1 r) [top3, bot3]
	print products
