{-
  A basic calculator for arithmetic expressions
  Based on the example in Chapter 8 of "Programming in Haskell"
  by Graham Hutton.

  Pedro Vasconcelos, 2025
-}
module Main where

import Parsing
import Data.Char

--
-- a data type for expressions
-- made up from integer numbers, + and *
--
data Expr = Num Integer
          | Var String -- Represent variables like "x" or "total"
          | Add Expr Expr
          | Mul Expr Expr
          | Sub Expr Expr
          | Div Expr Expr
          | Mod Expr Expr
          deriving Show

-- Command: represents the two things a user can do.
-- 1. Assign a value to a variable
-- 2. Just calculate a value
data Command = Assign String Expr -- Set variable String to result of Expr
              | Eval Expr -- Just evaluate this Expr
              deriving Show

-- Env (Environment): The "Memory" of the calculator.
-- List of pairs, mapping a name (String) to a value (Integer)
-- Example: [("x", 10), ("y", 20)]
type Env = [(String, Integer)]

-- a recursive evaluator for expressions
--
eval :: Env -> Expr -> Integer
eval _ (Num n) = n
eval env (Var x) = case lookup x env of
                      Just v -> v
                      Nothing -> error ("Undefined variable: " ++ x)
eval env (Add e1 e2) = eval env e1 + eval env e2
eval env (Mul e1 e2) = eval env e1 * eval env e2
eval env (Sub e1 e2) = eval env e1 - eval env e2
eval env (Div e1 e2) = eval env e1 `div` eval env e2
eval env (Mod e1 e2) = eval env e1 `mod` eval env e2

-- | a parser for expressions
-- Grammar rules:
--
-- expr ::= term exprCont
-- exprCont ::= '+' term exprCont | epsilon

-- term ::= factor termCont
-- termCont ::= '*' factor termCont | epsilon

-- factor ::= natural | '(' expr ')'

-- Parses a variable name
identifier :: Parser String
identifier = many1 (satisfy isAlpha)

-- Parses the user's input
-- It decides if the line is an Assignment or just an Expression
command :: Parser Command
command = do v <- identifier -- Try to parse an Assignment. Read the name
             char '=' -- Read the "=" sign
             e <- expr -- Read the math expression
             return (Assign v e) -- Wrap it in the 'Assign' command box
          <|>
          do e <- expr -- If no '=' found, just read a math expression
             return (Eval e) -- Wrap it in the 'Eval' command box

expr :: Parser Expr
expr = do t <- term
          exprCont t

exprCont :: Expr -> Parser Expr
exprCont acc = do char '+'
                  t <- term
                  exprCont (Add acc t)
               <|>
               do char '-'
                  t <- term
                  exprCont (Sub acc t)
               <|> return acc
              
term :: Parser Expr
term = do f <- factor
          termCont f

termCont :: Expr -> Parser Expr
termCont acc =  do char '*'
                   f <- factor  
                   termCont (Mul acc f)
                <|>
                do char '/'
                   f <- factor
                   termCont (Div acc f)
                <|>
                do char '%'
                   f <- factor
                   termCont (Mod acc f)
                <|> return acc

factor :: Parser Expr
factor = do n <- natural
            return (Num n)
          <|>
         do v <- identifier -- Check if it's a variable name. Return it as a Var expression
            return (Var v)
          <|>
          do char '('
             e <- expr
             char ')'
             return e
             

natural :: Parser Integer
natural = do xs <- many1 (satisfy isDigit)
             return (read xs)

----------------------------------------------------------------             
  
main :: IO ()
main
  = do txt <- getContents
       calculator [] (lines txt)

-- | read-eval-print loop
calculator :: Env -> [String] -> IO ()
calculator _ []  = return ()
calculator env (l:ls) = do
    let (output, newEnv) = execute env l
    putStrLn output
    calculator newEnv ls

-- | takes the current Environment and a String command
-- returns a tuple containing (Output String, New Environment)
execute :: Env -> String -> (String, Env)
execute env txt
  = case parse command txt of
      [ (cmd, "") ] -> process cmd env
      _ -> ("parse error", env)
    where
      process :: Command -> Env -> (String, Env)
      process (Eval e) env =
          let val = eval env e
          in (show val, env)
      process (Assign v e) env =
          let val = eval env e
              env' = (v, val) : env
          in (show val, env')

