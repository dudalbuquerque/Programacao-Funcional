-- double: multiplica o valor da cabeça da lista por 2
double :: [Int] -> [Int]
double [] = []
double (a:as) = (a * 2) : double as
       
-- member: ver se tem um certo elemento na lista
member :: [Int] -> Int -> Bool
member [] x = False
member (a:as) x
    | a == x = True
    | otherwise = member as x

-- digits: apenas os números de uma string (lista de caracter)
digits :: String -> String
-- digits :: char -> char
digits [] = []
digits (c:ch)
    | c >= '0' && c <= '9' = c : digits ch
    | otherwise = digits ch
    

-- sumpairs: soma os elementos da lista
sumpairs :: [(Int, Int)] -> [Int]
sumpairs [] = []
-- fst e snd é tipo first list[0] 
-- sumpairs (pair1:pairs) = (x + y) : sumpairs pairs
sumpairs ((x,y):pairs) = (x + y) : sumpairs pairs


           
main :: IO ()
main = do
  print (double [2, 5, 9])
  print (member [1, 2, 3] 3)
  print (digits "abc39x")
  print (sumpairs[(2,3),(3,4)])