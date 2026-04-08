isCrescent :: (Int, Int) -> Int -> Bool
isCrescent f 0 = True
isCrescent f n | f n >= f (n-1) = isCrescent f (n-1)
               | otherwise = False 
               
isCrescent' :: (Int, Int) -> Int -> Bool
isCrescent' f 0 = True
isCrescent' f n = (f >= f (f (n-1)) && isCrescent' f (n-1))

test :: Int -> Int
test n = n `mod` 10

main :: IO ()
main = do
    print (isCrescent' test 5) -- True => test 5 >= test 4 >= test 3 >= test 2 >= test 1 >= test 0
    print (isCrescent' test 6) -- False => test 6 >= test 5 >= test 4 >= test 3 >= test 2 >= test 1 >= test 0