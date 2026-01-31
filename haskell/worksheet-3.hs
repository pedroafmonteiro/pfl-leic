-- 3.1

-- (a)

{-# ANN myand "hlint: ignore Use foldr" #-}
myand :: [Bool] -> Bool
myand [] = True
myand (x : xs) = x && myand xs

-- (b)

{-# ANN myor "hlint: ignore Use foldr" #-}
myor :: [Bool] -> Bool
myor [] = False
myor (x : xs) = x || myor xs

-- (c)

{-# ANN myconcat "hlint: ignore Use foldr" #-}
myconcat :: [[a]] -> [a]
myconcat [] = []
myconcat (x : xs) = x ++ myconcat xs

-- (d)

myreplicate :: Int -> a -> [a]
myreplicate 0 v = []
myreplicate n v
  | n > 0 = v : myreplicate (n - 1) v
  | otherwise = []

-- (e)

myindex :: [a] -> Int -> a
myindex (x : xs) 0 = x
myindex (x : xs) n = myindex xs (n - 1)

-- (f)

myelem :: (Eq a) => a -> [a] -> Bool
myelem v [] = False
myelem v (x : xs)
  | v == x = True
  | otherwise = myelem v xs

-- 3.2

-- (a)

leastDiv :: Integer -> Integer
leastDiv n = ld_helper 2 n
  where
    ld_helper d n
      | d * d > n = n
      | n `mod` d == 0 = d
      | otherwise = ld_helper (d + 1) n

-- (b)

isPrimeFast :: Integer -> Bool
isPrimeFast n
  | n > 1 && leastDiv n == n = True
  | otherwise = False

-- 3.3

nub :: (Eq a) => [a] -> [a]
nub [] = []
nub (x : xs) = x : nub (filter (/= x) xs)

-- 3.4

intersperse :: a -> [a] -> [a]
intersperse _ [] = []
intersperse _ [a] = [a]
intersperse n (x : xs) = x : n : intersperse n xs

-- 3.5

-- (a)

insert :: (Ord a) => a -> [a] -> [a]
insert a [] = [a]
insert n (x : xs)
  | n <= x = n : x : xs
  | otherwise = x : insert n xs

-- (b)

{-# ANN isort "hlint: ignore Use foldr" #-}
isort :: (Ord a) => [a] -> [a]
isort [] = []
isort (x : xs) = insert x (isort xs)

-- 3.6

-- (a)

merge :: (Ord a) => [a] -> [a] -> [a]
merge [] list = list
merge list [] = list
merge (x : xs) (y : ys)
  | x <= y = x : merge xs (y : ys)
  | otherwise = y : merge (x : xs) ys

-- (b)

msort :: (Ord a) => [a] -> [a]
msort [] = []
msort [a] = [a]
msort list =
  let (list1, list2) = splitAt ((length list + 1) `div` 2) list
   in merge (msort list1) (msort list2)

-- 3.7

toBits :: Int -> [Int]
toBits 0 = [0]
toBits 1 = [1]
toBits n = toBits (n `div` 2) ++ [n `mod` 2]

-- 3.8

fromBits :: [Int] -> Int
fromBits [0] = 0
fromBits [1] = 1
fromBits (x : xs) = x * (2 ^ length xs) + fromBits xs

-- 3.9

divisors :: Integer -> [Integer]
divisors n = filter (\d -> n `mod` d == 0) [1 .. n]

-- 3.10

isPrimeFast2 :: Integer -> Bool
isPrimeFast2 n = n > 1 && all (\d -> n `mod` d /= 0) [2 .. floor (sqrt (fromIntegral n))]

-- 3.11

-- (a)

myappendHO :: [a] -> [a] -> [a]
myappendHO xs ys = foldr (:) ys xs

-- (b)

{-# ANN myconcatHO "hlint: ignore Eta reduce" #-}
{-# ANN myconcatHO "hlint: ignore Use concat" #-}
myconcatHO :: [[a]] -> [a]
myconcatHO xss = foldr (++) [] xss

-- (c)

{-# ANN myreverseHO1 "hlint: ignore Eta reduce" #-}
myreverseHO1 :: [a] -> [a]
myreverseHO1 xs = foldr (\x acc -> acc ++ [x]) [] xs

-- (d)

{-# ANN myreverseHO2 "hlint: ignore Eta reduce" #-}
{-# ANN myreverseHO2 "hlint: ignore Avoid lambda" #-}
myreverseHO2 :: [a] -> [a]
myreverseHO2 xs = foldl (\acc x -> x : acc) [] xs

-- (e)

{-# ANN myelemHO "hlint: ignore Eta reduce" #-}
{-# ANN myelemHO "hlint: ignore Avoid lambda using `infix`" #-}
myelemHO :: (Eq a) => a -> [a] -> Bool
myelemHO y xs = any (\x -> x == y) xs

-- 3.12

{-# ANN fromBitsHO "hlint: ignore Eta reduce" #-}
fromBitsHO :: [Int] -> Int
fromBitsHO xs = foldl (\acc x -> acc * 2 + x) 0 xs

-- 3.13

groupHO :: (Eq a) => [a] -> [[a]]
groupHO [] = []
groupHO (x : xs) = (x : takeWhile (== x) xs) : groupHO (dropWhile (== x) xs)

-- 3.14

-- (a)

{-# ANN intercalateHO "hlint: ignore Avoid lambda" #-}
intercalateHO :: a -> [a] -> [[a]]
intercalateHO x [] = [[x]]
intercalateHO x (y : ys) = (x : y : ys) : map (\z -> y : z) (intercalateHO x ys)

-- (b)

{-# ANN permutationsHO "hlint: ignore Avoid lambda" #-}
{-# ANN permutationsHO "hlint: ignore Use foldr" #-}
permutationsHO :: [a] -> [[a]]
permutationsHO [] = [[]]
permutationsHO (x : xs) = concatMap (\p -> intercalateHO x p) (permutationsHO xs)