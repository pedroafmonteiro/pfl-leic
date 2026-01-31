import Data.Bits (Bits (shift))
import Data.Char (chr, isLower, isUpper, ord)
import Data.List (nub)
import Test.QuickCheck

-- 4.1

calcPi1, calcPi2 :: Int -> Double
calcPi1 n = sum (take n terms)
  where
    numerators = cycle [4, -4]
    denominators = [1, 3 ..]
    terms = zipWith (/) numerators denominators
calcPi2 n
  | n <= 0 = 0.0
  | n == 1 = 3.0
  | otherwise = 3.0 + sum (take (n - 1) fractionalTerms)
  where
    numerators = cycle [4, -4]
    d1 = [2, 4 ..]
    d2 = [3, 5 ..]
    d3 = [4, 6 ..]
    denominators = zipWith3 (\a b c -> a * b * c) d1 d2 d3
    fractionalTerms = zipWith (/) numerators denominators

-- 4.2

twinPrimes :: [(Integer, Integer)]
twinPrimes = filter isTwinPrimePair (zip primes (tail primes))
  where
    isTwinPrimePair :: (Integer, Integer) -> Bool
    isTwinPrimePair (p, p') = p' == p + 2
    primes = [2, 3, 5, 7, 11, 13, 17, 19, 23, 29]

-- 4.3

hammingN :: Integer -> [Integer]
hammingN n = [2 ^ i * 3 ^ j * 5 ^ k | i <- [0 .. n], j <- [0 .. n - i], let k = n - i - j, k >= 0]

hammingList :: [Integer]
hammingList = nub (concat [hammingN n | n <- [0 ..]])

-- 4.4

-- (a)

merge :: [Integer] -> [Integer] -> [Integer]
merge (x : xs) (y : ys)
  | x < y = x : merge xs (y : ys)
  | x > y = y : merge (x : xs) ys
  | otherwise = x : merge xs ys

-- (b)

h :: [Integer]
h = 1 : merge (map (2 *) h) (merge (map (3 *) h) (map (5 *) h))

-- 4.5

-- (a)

rot13 :: String -> String
rot13 = map rot13Char
  where
    rot13Char :: Char -> Char
    rot13Char c
      | isLower c = shift 'a' c
      | isUpper c = shift 'A' c
      | otherwise = c
      where
        shift base char = chr $ baseOrd + ((currOrd - baseOrd + 13) `mod` 26)
          where
            baseOrd = ord base
            currOrd = ord char

-- 4.6

-- (a)

type AWord = String

type Line = [AWord]

type Paragraph = [Line]

fillWords :: Int -> [AWord] -> Paragraph
fillWords _ [] = []
fillWords maxLen (w : ws) =
  pack maxLen (length w) [w] ws
  where
    pack :: Int -> Int -> [AWord] -> [AWord] -> Paragraph

    pack _ _ lineAcc [] = [reverse lineAcc]
    pack limit currentLen lineAcc (x : xs)
      | currentLen + 1 + length x <= limit =
          pack limit (currentLen + 1 + length x) (x : lineAcc) xs
      | otherwise =
          reverse lineAcc : pack limit (length x) [x] xs