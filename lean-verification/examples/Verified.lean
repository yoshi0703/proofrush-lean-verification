theorem addZeroExample (n : Nat) : n + 0 = n := Nat.add_zero n

#check (addZeroExample : ∀ n : Nat, n + 0 = n)
#print axioms addZeroExample
