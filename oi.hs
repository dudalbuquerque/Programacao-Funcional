square :: int -> int
square x=x*x

allEqual :: int -> int -> int -> bool
allEqual n m p = (n == m) && (m == p) =

maxi :: int -> int -> int
maxi n m | n>=m = n
         | otherwise = m
