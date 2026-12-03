module Main where

import Data.List (elemIndex, foldl', sortOn)

pattern :: String
pattern = "roygbv"

pattern2 :: String
pattern2 = pattern ++ pattern

patternlen :: Int
patternlen = length pattern

main :: IO ()
main = do
	commands <- filter (\c -> c /= '\n') <$> getContents
	let	i = foldl' nextpos 0 commands
		i' = nextpos' 0 commands
	print pattern
	print (i, i')

nextpos :: Int -> Char -> Int
nextpos i c =
	let	i' = mod i patternlen
		pattern' = drop (i' + 1) pattern2
		i'' = case elemIndex c pattern' of
				Just n -> n + 1
				Nothing -> 0
	in	i + i''

nextpos' :: Int -> String -> Int
nextpos' i "" = i
nextpos' i s =
	let	i' = mod i patternlen
		pattern' = drop (i' + 1) pattern2
		(c:s') = reverse (sortOn (\c -> case elemIndex c pattern' of Just n -> n; Nothing -> 0) s)
	in	nextpos' (nextpos i c) s'
