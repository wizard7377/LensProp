module Data.Lens.Types 

public export
Getter : Type -> Type -> Type
Getter a s = s -> a

public export 
interface Getting (f : Type) (a : Type) (s : Type) where 
  getting : f -> Getter a s
public export
Setter : (a : Type) -> (b : a -> Type) -> (s : Type) -> (t : ((x : a) -> b x) -> Type) -> Type
Setter a b s t = (p : ((x : a) -> b x)) -> (s -> t p)
 
public export 
interface Setting (f : Type) (a : Type) (b : a -> Type) (s : Type) (t : ((x : a) -> b x) -> Type) where 
  setting : f -> Setter a b s t 
public export
Setter' : Type -> Type -> Type -> Type -> Type 
Setter' a b s t = (a -> b) -> (s -> t)
  
public export 
simplify : Setter' a b s t -> Setter a (const b) s (const t)
simplify = id
  
