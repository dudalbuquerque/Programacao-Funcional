-- 1. Esconde as funções padrão para usar as SUAS
import Prelude hiding ((++), length)

--Concatenação
(+++) :: [t] -> [t] -> [t] -- pra qualquer tipo de variável, por conta do [t]
[] +++ y = y
(x:xs) +++ y = x : (xs+++y)


length :: [t] -> Int
length [] = 0
length (a:as) = 1 + length as

-- repete o ch n vezes
rep 0 ch = []
rep n ch = ch : rep (n-1) ch

main :: IO ()
main = do
    let lista1 = ['a', 'b', 'c']
    let lista2 = ['4', '5', '6']
    let resultado = lista1 +++ lista2
    
    putStrLn "--- Testando Concatenação de Listas ---"
    putStrLn $ "Lista A: " +++ show lista1
    putStrLn $ "Lista B: " +++ show lista2
    putStrLn $ "Resultado: " +++ show resultado
    
    putStrLn (rep 10 'y')

    putStrLn $ show [x*2 | x <- [0..1000000], x > 4, x<=6]