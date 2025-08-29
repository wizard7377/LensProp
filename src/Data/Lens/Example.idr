module Data.Lens.Example 
import Data.Vect
import Data.Lens.Types

  
GetFst = {a : Type} -> {p : a -> Type} -> DPair a p -> a
getFst : GetFst
getFst (x ** p) = x
SetFst = {a : Type} -> {p : a -> Type} -> ((x : a) -> (y : a ** (p x -> p y))) -> DPair a p -> DPair a p
  
export
setFst : SetFst
setFst f (x ** p) = let 
  (y ** q) = f x
  p' = q p
  in (y ** p')

export
vec : (n : Nat ** Vect n Int)
vec = (_ ** [0,0,0])

  
