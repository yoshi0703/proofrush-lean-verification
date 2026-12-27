theorem nearbyExample (n : Nat) : n + 0 = n := Nat.add_zero n

-- Intentional failure: the proved theorem does not match the expected type.
#check (nearbyExample : ∀ n : Nat, n + 1 = n)
