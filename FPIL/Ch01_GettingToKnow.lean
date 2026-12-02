/-! # Functional Programming in Lean, Chapter 1: Getting to Know Lean -/
#check (1 + 2 : Nat)

def hello: String := "Hello"
def lean: String := "Lean"

#eval String.append hello (String.append " " lean)

def add1 (n : Nat) : Nat := n + 1

#eval add1 7

def maximum (n : Nat) (k : Nat) : Nat :=
  if n < k then
    k
  else n

#check maximum

def joinWithString (delim : String) (s1 : String) (s2 : String) : String :=
  String.append s1 (String.append delim s2)

#eval joinWithString " , " "Hello" "World"

def volume (height : Nat) (width : Nat) (depth : Nat) :=
  height * width * depth

structure RectangularPrism where
  height : Float
  width  : Float
  depth  : Float

def prismVolume (r : RectangularPrism) : Float :=
  r.height * r.width * r.depth

#eval volume 3 4 5

def prism : RectangularPrism :=
  { height := 3.0, width := 4.0, depth := 5.0 : RectangularPrism }

#eval prismVolume prism

structure Point where
  x : Float
  y : Float

structure Segment where 
  p1 : Point
  p2 : Point

def length (s : Segment) : Float :=
  Float.sqrt (((s.p2.x - s.p1.x) ^ 2) + ((s.p2.y - s.p1.y) ^ 2))

def seg : Segment :=
  { 
    p1 := { x := 0, y := 0 : Point },
    p2 := { x := 3, y := 4 : Point }
    : Segment
  }

#eval length seg

#check Type

-- 1.6 exercises

def lastItem { α : Type } (xs : List α) : Option α :=
  match xs with
  | [] => none
  | x :: [] => some x
  | _ :: xs' => lastItem xs'

def singleton := [1]

def threeItems := [1, 2, 3]

def evenLength := [1, 2, 3, 4]

#eval lastItem evenLength
#eval lastItem threeItems
#eval lastItem singleton
#eval lastItem ([] : List Empty) 

def List.findFirst? {α : Type} (xs : List α) (predicate : α → Bool) : Option α :=
    match xs with
    | [] => none
    | x :: xs' =>
      match predicate x with
      | true => some x
      | false => xs'.findFirst? predicate

def isThree (val : Nat) : Bool := val == 3

#print Nat

def isEven (val: Nat) : Bool :=
  match val with
  | Nat.zero => true
  | Nat.succ k => !isEven k

#eval ([1, 2, 3] : List Nat).findFirst? isThree
#eval [1, 2, 4].findFirst? isThree
#eval ([] : List Nat).findFirst? isThree
#eval [1, 2, 3, 4, 5].findFirst? isThree
#eval [1, 2, 3, 4].findFirst? isEven

def Prod.switch {α β : Type} (pair : α × β) : β × α :=
  Prod.mk pair.snd pair.fst 

#check Prod
#print Prod

#eval (Prod.mk 'a' 2).switch
#eval (Prod.mk Unit.unit 1).switch

inductive PetName where 
  | dog : String -> PetName
  | cat : String -> PetName 

def myDog : PetName := PetName.dog "Fluffy" 
def myCat : PetName := PetName.cat "Mittens"

def isCatName (name : PetName) : Bool :=
  name matches .cat _

#eval isCatName myCat
#eval isCatName myDog

-- intentionally not using simultaneous matching since it hasn't been covered yet
def zip {α β : Type} (xs : List α) (ys : List β) : List (α × β) :=
  match xs with
  | [] => []
  | .cons x xs' => match ys with
    | [] => []
    | .cons y ys' => List.cons (Prod.mk x y) (zip xs' ys')

#print List
#print Prod

#eval zip [1, 2,] ['a', 'b', 'c',]
#eval zip ([] : List Nat) ([1])

-- still intentionally avoiding simultaneous matching
def take {α : Type} (xs : List α) (n : Nat) : List α :=
  match n with
  | Nat.zero => []
  | Nat.succ k =>
    match xs with
    | [] => []
    | x :: xs' => x :: take xs' k

#print Nat

#eval take [1, 2, 3] 1
#eval take [1, 2, 3] 5
#eval take [1, 2, 3] 0
#eval take ([] : List Nat) 5
#eval take ['a', 'b', 'c'] 2

def distribute {α β γ}  (prod : α × (β ⊕ γ)) : (α × β) ⊕ (α × γ) :=
  match prod with
  | Prod.mk x (Sum.inl j) => Sum.inl (Prod.mk x j)
  | Prod.mk x (Sum.inr k) => Sum.inr (Prod.mk x k)

#print Sum
#print Prod
#print Char
#print Bool

#eval distribute (Prod.mk 1 (Sum.inl 'a' : Char ⊕ Bool))
#eval distribute (Prod.mk 2 (Sum.inr false : Char ⊕ Bool))

def sumToProd {α β γ} (sum : (α × β) ⊕ (α × γ)) : α × (β ⊕ γ) :=
  match sum with
  | Sum.inl (Prod.mk x j) => Prod.mk x (Sum.inl j)
  | Sum.inr (Prod.mk x k) => Prod.mk x (Sum.inr k)

#eval sumToProd (distribute (Prod.mk 1 (Sum.inl 'a' : Char ⊕ Bool)))
#eval sumToProd (distribute (Prod.mk 2 (Sum.inr false : Char ⊕ Bool)))

def timesTwo {α : Type} (prod : Bool × α) : α ⊕ α :=
  match prod with
  | Prod.mk true x => Sum.inl x
  | Prod.mk false x => Sum.inr x

#eval timesTwo (Prod.mk true 1)
#eval timesTwo (Prod.mk false 1)

def timesTwoReverse {α : Type} (sum : α ⊕ α) : Bool × α := 
  match sum with
  | Sum.inl x => Prod.mk true x
  | Sum.inr x => Prod.mk false x

#eval timesTwoReverse (timesTwo (Prod.mk true 1))
#eval timesTwoReverse (timesTwo (Prod.mk false 1))










