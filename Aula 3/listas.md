### Exemplos de tipos de listas

```haskell
[1,2,3,4] :: [Int]
[(5, True), (7, False)] :: [(Int, Bool)]
[[4,2],[3,7,7,1],[9]] :: [[Int]]

[5] == 5:[]
[4,5] == 4:(5:[])
[2,3,4,5] == 2:3:4:5:[]

[1,2,3] == 1 : (2 : (3 : []))


### Solução de recursão

- **Caso base:** `sumList [] = 0`
- **Caso recursivo:** `sumList (a:as) = a + sumList as`

### Operador cons (:)

- Esse é MUITO importante.
    a : as
    a → cabeça (head)
    as → cauda (tail)

- Head e Tail
    ```haskell
    head [1,2,3]  -- 1
    tail [1,2,3]  -- [2,3]
    head []  -- erro

- Funções básicas
    Tamanho
    ```haskell
        length [1,2,3]  -- 3
    Soma
    ```haskell
        sum [1,2,3]  -- 6
    Concatenar listas
    ```haskell
        [1,2] ++ [3,4]  -- [1,2,3,4]

## Recursão em listas (ESSENCIAL)

    - Quase tudo em lista segue esse padrão:
        
    ```haskell
    func [] = caso base
    func (a:as) = usa a + recursão com as

        - Exemplo:

            sumList [] = 0
            sumList (a:as) = a + sumList as