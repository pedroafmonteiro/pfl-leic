-- 5.1

data List a = Empty | Cons a (List a)

toList :: [a] -> List a
toList []     = Empty
toList (x:xs) = Cons x (toList xs)

fromList :: List a -> [a]
fromList Empty       = []
fromList (Cons x xs) = x : fromList xs

-- 5.2

data Suit = Clubs | Spades | Hearts | Diamonds
  deriving (Show, Enum, Bounded, Eq, Ord)

data Face = Two | Three | Four | Five | Six | Seven | Eight | Nine | Ten | Jack | Queen | King | Ace
  deriving (Show, Enum, Bounded, Eq, Ord)

data Card = Card Face Suit

instance Show Card where
  show (Card face suit) = show face ++ " of " ++ showSuit suit
    where
      showSuit :: Suit -> String
      showSuit Clubs    = "♣"
      showSuit Spades   = "♠"
      showSuit Hearts   = "♡"
      showSuit Diamonds = "♢"

allCards :: [Card]
allCards = [Card face suit | face <- [minBound .. maxBound], suit <- [minBound .. maxBound]]

-- 5.3

cmp1 :: Card -> Card -> Ordering
cmp1 (Card f1 s1) (Card f2 s2) =
  case compare s1 s2 of
    EQ -> compare f1 f2
    other -> other

cmp2 :: Card -> Card -> Ordering
cmp2 (Card f1 s1) (Card f2 s2) =
  case compare f1 f2 of
    EQ -> compare s1 s2
    other -> other