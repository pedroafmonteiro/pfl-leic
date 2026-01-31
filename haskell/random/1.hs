type Student = String

type Grade = Int

type Result = (Student, Grade) -- Example: ("Alice", 14)

type Class = [Result] -- Example: [("Alice", 14), ("Bob", 8)]

status :: Result -> String
status (_, r)
  | r >= 10 = "Pass"
  | otherwise = "Fail"

applyBonus :: Class -> Class
applyBonus results = [(name, min 20 (grade + 2)) | (name, grade) <- results]

getFailures :: Class -> [Student]
getFailures [] = []
getFailures ((name, grade):rest)
    | grade < 10 = name : getFailures rest
    | otherwise = getFailures rest