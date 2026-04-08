-- pré-definida
--map: necessária quando for aplicar uma mesma função para todos os elementos da lista
map :: (t -> u) -> [t] -> [u]
map f [] = []
map f (a:as) = f a : map f as


## função foldr
- não funciona com lista vazia -> caso base é [a] = a
- combina dois a dois (elementos da lista)

´´´

´´´