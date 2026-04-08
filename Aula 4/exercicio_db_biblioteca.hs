-- 1. Esconde as funções padrão para usar as SUAS
import Prelude hiding ((++), length)

--Concatenação
(++) :: [t] -> [t] -> [t] -- pra qualquer tipo de variável, por conta do [t]
[] ++ y = y
(x:xs) ++ y = x : (xs++y)


length :: [t] -> Int
length [] = 0
length (a:as) = 1 + length as

-- repete o ch n vezes
rep 0 ch = []
rep n ch = ch : rep (n-1) ch

type Pessoa = String
type Livro = String
type BancoDados = [(Pessoa, Livro)]
baseExemplo :: BancoDados
baseExemplo = [
              ("Sergio", "O senhor dos Aneis"),
              ("Andre", "Duna"),
              ("Fernando", "Jonathan Strange & Mr. Norrell"),
              ("Fernando", "Duna")
              ]

livros :: BancoDados -> Pessoa -> [Livro]
livros db pessoa = [liv|(pess, liv) <- db, pess == pessoa]

livros2 :: BancoDados -> Pessoa -> [Livro]
livros2 [] pess = []
livros2 ((pess,liv):as) pessoa 
  | pess /= pessoa = livros2 as pessoa
  | pess == pessoa = liv : livros2 as pessoa

emprestimos :: BancoDados -> Livro -> [Pessoa]
emprestimos db livro = [pess|(pess,liv) <- db, liv == livro]

qtdEmprestimos :: BancoDados -> Livro -> Int
qtdEmprestimos [] _ = 0
qtdEmprestimos ((pess,liv):as) livro 
  | liv /= livro = 0 + qtdEmprestimos as livro
  | liv == livro = 1 + qtdEmprestimos as livro

qtdEmprestimos2 :: BancoDados -> Pessoa -> Int
qtdEmprestimos2 db pess = length (livros db pess)

emprestado :: BancoDados -> Livro -> Bool
emprestado db livro = (emprestimos db livro /= [])


emprestar :: BancoDados -> Pessoa -> Livro -> BancoDados
emprestar db pess liv = (pess, liv) : db

devolver :: BancoDados -> Pessoa -> Livro -> BancoDados
devolver [] _ _ = []
devolver ((pess, liv):db) pessoa livro
  | pess == pessoa && liv == livro = db
  | otherwise = (pess, liv) : (devolver db pessoa livro)

devolver2 :: BancoDados -> Pessoa -> Livro -> BancoDados
devolver2 db pess liv = [(p1, l1) | (p1, l1) <- db, (p1, l1) /= (pess, liv)] -- aqui tem um problema, se tiver mais de um registro igual, ele vai remover todos

main :: IO ()
main = do
    putStrLn "=== Sistema de Biblioteca ==="
    
    -- Testando: Livros do Fernando
    let livrosDoFernando = livros baseExemplo "Fernando"
    putStrLn $ "Livros com o Fernando: " ++ show livrosDoFernando
    
    -- Testando: Quem pegou "Duna"
    let quemPegouDuna = emprestimos baseExemplo "Duna"
    putStrLn $ "Quem pegou 'Duna': " ++ show quemPegouDuna
    
    -- Testando: Quantidade de emprestimos de um livro específico
    let totalDuna = qtdEmprestimos baseExemplo "Duna"
    let totalSenhor = qtdEmprestimos baseExemplo "O senhor dos Aneis"
    
    putStrLn $ "Total de emprestimos de 'Duna': " ++ show totalDuna
    putStrLn $ "Total de 'O senhor dos Aneis': " ++ show totalSenhor