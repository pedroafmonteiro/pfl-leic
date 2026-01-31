type Description = String

type Amount = Int

type Transaction = (Description, Amount)

-- Example: ("Salary", 1000) or ("Netflix", -15)

type Statement = [Transaction]

-- Example: [("Salary", 1000), ("Netflix", -15), ("Rent", -500)]

onlyWithdrawals :: Statement -> [Amount]
onlyWithdrawals stats = [amount | (desc, amount) <- stats, amount < 0]

finalBalance :: Statement -> Int
finalBalance [] = 0
finalBalance ((desc, amount) : rest) =
  amount + finalBalance rest

bigSpenders :: Statement -> [String]
bigSpenders stats = map fst (filter (\(_, amount) -> amount < -50) stats)

data MyTree = Empty 
            | Node Int MyTree MyTree

sumTree :: MyTree -> Int
sumTree Empty = 0
sumTree (Node value left right) = value + sumTree left + sumTree right