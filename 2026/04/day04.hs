module Main where

import Data.List (find, foldl', nub, sortOn)

language :: String
language = "roygbv"

main :: IO ()
main = do
	barcodes <- lines <$> getContents
	let	commands = map (\b -> build b) barcodes
		lengths = map (\c -> length c) commands
		sum = foldl' (+) 0 lengths
	--print commands
	print lengths
	print sum

-- "?r" -> ["r", "g", "b", "v", "rr", "gr", "br", "vr"] -> "r"
-- map barcodes from string to
-- map characters from ? -> [tgbv]
build :: String -> String
build b =
	let	l = length b
		b' = remap b
		p = find (\t -> match b (take l (repeatn l t))) b'
	in case p of
		Just x -> x
		Nothing -> ""

expand :: [Char] -> [[Char]]
expand ('?':rest) = [language] ++ (expand rest)
expand (c:rest) = [[c]] ++ (expand rest)
expand [] = []

-- expand the pattern into it's prospective inputs
remap :: String -> [String]
remap p = nub (drop 1 (foldl' (\a pos ->
		a ++ (foldl' (\a2 perm ->
			a2 ++ map (\c -> perm ++ [c]) pos
		) [] a)
	) [""] (expand p)))

repeatn :: Int -> String -> String
repeatn k s = foldl' (\a _ -> a ++ s) "" [1..k]

match :: String -> String -> Bool
match b p =
	let	ip = zipWith (\i c -> (i, c)) [0..] p
	in	all (\(i, c) -> (b !! i) == '?' || c == (b !! i)) ip
