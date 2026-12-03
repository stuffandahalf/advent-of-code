module Main where

import Data.List (elemIndex, foldl')

pattern = "roygbv"

main :: IO ()
main = do
	commands <- filter (\c -> c /= '\n') <$> getContents
	let	i = foldl' nextpos 0 commands
	print i

nextpos :: Int -> Char -> Int
nextpos i c =
	let	i' = mod i (length pattern)
		pattern' = drop (i' + 1) (pattern ++ pattern)
		i'' = case elemIndex c pattern' of
				Just n -> n + 1 
				Nothing -> 0
	in	i + i''
