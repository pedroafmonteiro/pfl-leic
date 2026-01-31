-- 2.1

{-# ANN classifyConditional "hlint: ignore Use guards" #-}
classifyConditional :: Int -> String
classifyConditional x =
  if x >= 0 && x <= 9
    then "failed"
    else
      ( if x >= 10 && x <= 12
          then "passed"
          else
            ( if x >= 13 && x <= 15
                then "good"
                else
                  ( if x >= 16 && x <= 18
                      then "very good"
                      else
                        ( if x >= 19 && x <= 20
                            then "excellent"
                            else "must be between 0 and 20"
                        )
                  )
            )
      )

classifyGuards :: Int -> String
classifyGuards x
  | x >= 0 && x <= 9 = "failed"
  | x <= 12 = "passed"
  | x <= 15 = "good"
  | x <= 18 = "very good"
  | x <= 20 = "excellent"
  | otherwise = "must be between 0 and 20"

-- 2.2

classifyBMI :: Float -> Float -> String
classifyBMI w h
  | bmi < 18.5 = "underweight"
  | bmi < 25 = "normal weight"
  | bmi < 30 = "overweight"
  | otherwise = "obese"
  where
    bmi = w / (h * h)

-- 2.3

-- (a)

max3, min3 :: (Ord a) => a -> a -> a -> a
{-# ANN max3 "hlint: ignore Use max" #-}
max3 x y z = if x >= secMax then x else secMax where secMax = if y >= z then y else z
{-# ANN min3 "hlint: ignore Use min" #-}
min3 x y z = if x <= secMin then x else secMin where secMin = if x <= z then y else z

-- (b)
max3e, min3e :: (Ord a) => a -> a -> a -> a
max3e x y z = max x (max y z)
min3e x y z = min x (min y z)

-- 2.4

xor :: Bool -> Bool -> Bool
xor True True = False
xor False False = False
xor True False = True
xor False True = True

-- 2.5

safetailConditional :: [a] -> [a]
safetailConditional list = if null list then [] else tail list

safetailGuards :: [a] -> [a]
safetailGuards list
  | null list = []
  | otherwise = tail list

safetailPatterns :: [a] -> [a]
safetailPatterns [] = []
safetailPatterns (_ : list) = list

-- 2.6

-- (a)

short1 :: [a] -> Bool
short1 xs = (length xs < 3) && True

-- (b)

short2 :: [a] -> Bool
short2 [] = True
short2 [_] = True
short2 [_, _] = True
short2 _ = False

-- 2.7

-- (a)

medianComp :: (Ord a) => a -> a -> a -> a
medianComp a b c
  | (b <= a && a <= c) || (c <= a && a <= b) = a
  | (a <= b && b <= c) || (c <= b && b <= a) = b
  | otherwise = c

-- (b)

medianArith :: (Num a, Ord a) => a -> a -> a -> a
medianArith a b c = valueSum - max a (max b c) - min a (min b c)
  where
    valueSum = a + b + c

-- 2.8

propDivs :: Integer -> [Integer]
propDivs n = [d | d <- [1 .. n], n `mod` d == 0 && d < n]

-- 2.9

perfects :: Integer -> [Integer]
perfects n = [i | i <- [1 .. n], sum (propDivs i) == i]

-- 2.10

pyths :: Integer -> [(Integer, Integer, Integer)]
pyths n = [(x, y, z) | x <- [1 .. n], y <- [1 .. n], z <- [1 .. n], x ^ 2 + y ^ 2 == z ^ 2]

-- 2.11

isPrime :: Integer -> Bool
isPrime n
  | propDivs n == [1] = True
  | otherwise = False

-- 2.12

myconcat :: [[a]] -> [a]
myconcat xss = [x | xs <- xss, x <- xs]

myreplicate :: Int -> b -> [b]
myreplicate a b = [b | _ <- [1..a]]

mybang :: [a] -> Int -> a
mybang xs i = head [x | (j,x) <- zip [0..] xs, j == i]

-- 2.13

-- (a)

binom :: Integer -> Integer -> Integer
binom n k = product [1..n] `div` (product [1..k] * product [1..(n - k)])

-- (b)

pascal :: Integer -> [[Integer]]
pascal n = [[binom x y | y <- [0..x]] | x <- [0..n]]