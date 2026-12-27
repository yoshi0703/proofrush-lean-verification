theorem unfinishedExample (n : Nat) : n + 0 = n := by
  sorry

-- The type matches, but the audit exposes the placeholder.
#check (unfinishedExample : ∀ n : Nat, n + 0 = n)
#print axioms unfinishedExample
