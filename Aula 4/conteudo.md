#### Um switch (varios ifs e elifs) 
- Para haskell tem o **case**
    ```
        
    ```
- comprimento 
    ```
    length :: [t] -> Int
    length [] = 0
    legth (a:as) = 1+ length as
    ```
- Concatenação
    ```
       (++) :: [t] -> [t] -> [t]
       [] ++ y = y
       (x:xs) ++ y = x : (xs ++ y)
    ```
Essas funções são polimórficas!


- Zip (função pré definida) -> lista de pares
    ```
    Lista A: ["Alice", "Bob"]
    Lista B: [25, 30]

    O zip vai resultar em:
    [("Alice", 25), ("Bob", 30)]

    ```

    ```
    meuZip :: [a] -> [b] -> [(a, b)]
    meuZip [] _ = []           -- Se a primeira lista acabar, para.
    meuZip _ [] = []           -- Se a segunda lista acabar, para.
    meuZip (x:xs) (y:ys) = (x, y) : meuZip xs ys
        
    ``` 