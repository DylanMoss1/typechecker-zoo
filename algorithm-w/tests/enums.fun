# Basic enum tests

# Polymorphic Maybe enum
data Maybe a = Nothing | Just a; Nothing
data Maybe a = Nothing | Just a; Just 42
data Maybe a = Nothing | Just a; Just true

# Pattern matching on Maybe
data Maybe a = Nothing | Just a; match (Just 42) { Nothing -> 0, Just x -> x }
data Maybe a = Nothing | Just a; match Nothing { Nothing -> 0, Just x -> x }

# Polymorphic List enum
data List a = Nil | Cons a (List a); Nil
data List a = Nil | Cons a (List a); Cons 1 Nil
data List a = Nil | Cons a (List a); Cons 1 (Cons 2 Nil)

# Pattern matching on List
data List a = Nil | Cons a (List a); match (Cons 1 Nil) { Nil -> 0, Cons x xs -> x }

# Nested pattern matching
data List a = Nil | Cons a (List a); match (Cons 1 (Cons 2 Nil)) { Nil -> 0, Cons x (Cons y ys) -> x }

# Enum with tuple constructor
data Pair a b = MkPair a b; MkPair 1 true
data Pair a b = MkPair a b; match (MkPair 1 true) { MkPair x y -> x }

# Constructor as a function (currying)
data Maybe a = Nothing | Just a; let f = Just in f 42
data List a = Nil | Cons a (List a); let cons = Cons in cons 1 Nil

# Wildcard patterns
data Maybe a = Nothing | Just a; match (Just 42) { _ -> 0 }
data List a = Nil | Cons a (List a); match (Cons 1 Nil) { Cons _ _ -> 42 }

# Multiple constructors with different arities
data Either a b = Left a | Right b; Left 42
data Either a b = Left a | Right b; Right true
data Either a b = Left a | Right b; match (Left 42) { Left x -> x, Right y -> 0 }

# Complex nested types
data Tree a = Leaf a | Node (Tree a) (Tree a); Leaf 42
data Tree a = Leaf a | Node (Tree a) (Tree a); Node (Leaf 1) (Leaf 2)
