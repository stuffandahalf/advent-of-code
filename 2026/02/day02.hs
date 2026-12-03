module Main where

import Data.List (elemIndex, foldl', sortOn)

pattern = "roygbv"

main :: IO ()
main = do
	commands <- filter (\c -> c /= '\n') <$> getContents
	let	i = foldl' nextpos 0 commands
		i' = nextpos' 0 commands
	print (i, i')

nextpos :: Int -> Char -> Int
nextpos i c =
	let	i' = mod i (length pattern)
		pattern' = drop (i' + 1) (pattern ++ pattern)
		i'' = case elemIndex c pattern' of
				Just n -> n + 1
				Nothing -> 0
	in	i + i''

nextpos' :: Int -> String -> Int
nextpos' i "" = i
nextpos' i s =
	let	i' = mod i (length pattern)
		pattern' = drop (i' + 1) (pattern ++ pattern)
		(c:s') = reverse (sortOn (\c -> case elemIndex c pattern' of Just n -> n; Nothing -> 0) s)
	in	nextpos' (nextpos i c) s'
