total :: (Int -> Int) -> Int -> Int
total f 0 = f 0
total f n = total f (n-1) + f n

totalVendas n = total vendas n

-- Maximo de uma função => maximo de 
maxFUn :: (Int -> Int) -> Int -> Int
maxFun f 0 = f 0
maxFun f n = maxi (maxFun f (n-1)) (f n)
  where maxi x y 
          | x >= y = x
          | otherwise = y

zeroInRange :: (Int -> Int) -> Int -> Bool
zeroInRange f 0 = (f 0 == 0)
zeroInRange f n = (zeroInRange f (n-1)) || (f n == 0)