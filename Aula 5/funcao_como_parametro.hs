applyTwice :: (t -> t) -> t -> t
applyTwice f x = f (f x)

maisDez :: Int -> Int
maisDez x = (x + 10)

vezesVinte :: Int -> Int
vezesVinte x = (x * 20)

add5Espacos :: String -> String
add5Espacos str = "     " ++ str

main :: IO ()
main = do
    print (applyTwice maisDez 5) 
    -- 25 => maisDez (maisDez 5)
        -- maisDez 5 = 15
        -- maisDez 15 = 25
    
    print (applyTwice vezesVinte 2) -- 800 => vezesVinte (vezesVinte 2)

    print (applyTwice add5Espacos "Haskell")
    -- "          Haskell" => add5Espacos (add5Espacos "Haskell")