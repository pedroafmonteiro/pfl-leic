-- 1.1

incr :: Int -> Int
incr x = x + 1

triple :: Int -> Int
triple x = 3 * x

welcome :: String -> String
welcome name = "Hello, " ++ name ++ "!"

count :: String -> String
count str = show (length str) ++ " characters."

{-

(a) incr (triple 3)
    10

(b) triple (incr (3+1))
    15

(c) triple (incr 3 + 1)
    15

(d) triple (incr 3) + 1
    13

(e) welcome "Harry" ++ welcome "Potter"
    "Hello, Harry!Hello, Potter!"

(f) welcome ("Harry" ++ " Potter")
    "Hello, Harry Potter!"

(g) welcome (welcome "Potter")
    "Hello, Hello, Potter!!"

(h) count "Expelliarmus!"
    "13 characters."

(i) count (count "Expelliarmus!")
    "14 characters."

-}

-- 1.2

leftHalf :: [Int] -> [Int]
leftHalf list = take (length list `div` 2) list

rightHalf :: [Int] -> [Int]
rightHalf list = drop (length list `div` 2) list

-- 1.3

-- (a)

second :: [Int] -> Int
second list = list !! 1

-- (b)

lastMe :: [Int] -> Int
lastMe list = list !! (length list - 1)

-- (c)

initMe :: [Int] -> [Int]
initMe list = take (length list - 1) list

-- (d)

middle :: [Int] -> Int
middle list = list !! (length list `div` 2)

-- (e)

checkPalindrome :: String -> Bool
checkPalindrome string = string == reverse string

-- 1.4

checkTriangle :: Float -> Float -> Float -> Bool
checkTriangle a b c = a < sum [b, c] && b < sum [a, c] && c < sum [a, b]

-- 1.5

triangleArea :: Float -> Float -> Float -> Float
triangleArea a b c = sqrt (product [s, s - a, s - b, s - c])
  where
    s = sum [a, b, c] / 2

-- 1.6

{-

(a) - (3)

(b) - (4)

(c) - (2)

(d) - (1)

(e) - (8)

(f) - (7)

(g) - (10)

(h) - (9)

(i) - (6)

(j) - (5)

-}

-- 1.7 -> (b), (c), (d), (g), (j), (k), (n), (o)

-- 1.8

{-

(a) - [a] -> a

(b) - (a, b) -> (b, a)

(c) - a -> (a, a)

(d) - Num a => a -> a

(e) - Fractional a => a -> a

(f) - Fractional a => a -> a -> a

(g) - Char -> Bool

(h) - Ord a => a -> a -> Bool

(i) - Eq a => [a] -> Bool

(j) - (a -> a) -> a -> a

-}