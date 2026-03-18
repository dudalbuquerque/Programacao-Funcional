divisores  :: Int -> [Int]
divisores 0 = []
divisores 1 = [1]
divisores x = aux x x
    where aux :: Int -> Int -> [Int]
          aux valor 1 = [1]
          aux valor teste 
              | valor `mod` teste == 0 = teste : aux valor (teste -1)
              | otherwise = aux valor (teste-1) 

-- member: ver se tem um certo elemento na lista
member :: [Int] -> Int -> Bool
member [] x = False
member (a:as) x
    | a == x = True
    | otherwise = member as x

temIntersecao :: [Int] -> [Int] -> Bool
temIntersecao [] lista2 = False
temIntersecao (x:xs) lista2 
    | x /= 1 && member lista2 x = True
    | otherwise = temIntersecao xs lista2


primosEntreSi :: Int -> Int -> Bool
primosEntreSi x y = not (temIntersecao (divisores x) (divisores y))


main :: IO ()
main = do
    print (primosEntreSi 5 10) --False
    print (primosEntreSi 4 5)  --True