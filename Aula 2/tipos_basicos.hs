{-# LANGUAGE OverloadedStrings #-}

sumSquares1 :: Int -> Int -> Int
sumSquares1 x y = sqx + sqy
  where 
    sqx = x * x
    sqy = y * y
        
sumSquare2 :: Int -> Int -> Int
sumSquare2 x y = sq x + sq y
  where 
    sq z = z * z
  
sumSquare3 :: Int -> Int -> Int
sumSquare3 x y = 
  let sqX = x * x
      sqY = y * y
  in sqX + sqY
                  

equalCount:: Int -> Int -> Int -> Int -> Int
equalCount mx v1 v2 v3 
            | mx == v1 && mx == v2 && mx == v3 =3
            | mx /= v1 && mx /= v2 = 1
            | mx /= v2 && mx /= v3 = 1
            | mx /= v1 && mx /= v3 = 1
            | outherwise = 2

maxiThree:: Int -> Int -> Int -> Int
maxiThree x y z 
          | x >= y && x >= z = x
          | y >= z = y
          | outherwise p

ehPrimo:: Int -> Bool
ehPrimo 1 = False
ehPrimo 2 = True
ehPrimo n = temDivisores n (n-1)
  where temDivisores :: Int -> Int -> Bool
        temDivisores 
  
  
maxThreeOccurs :: Int -> Int -> Int -> (Int, Int)
maxThreeOccurs m n p = max(mx, eqCount)
  where mx = maxiThree m n p
        epCount = equalCount mx m n p
        maxiThree x y z = max (max x y) z
  
           
main :: IO ()
main = do
  print (sumSquares1 3 4)
  print (sumSquare2 3 4)
  print (sumSquare3 3 4)