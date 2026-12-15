/-!
# Circular reasoning via a hidden `sorry`

The deduction chain `H → A → B → C → T` is a correct proof of `T` from `H`.

The classic mistake: we cannot justify one link, say `A → B`, so we obtain
`B` from the *conclusion* instead, via the (true) fact `T → B`:

    H → A    B → C → T
             ↑       │
             └── T ──┘   (T is used to prove T)

Lean rejects this out of the box: using `T` inside its own proof is a
recursive call that does not terminate. Here it is smuggled in as fake
well-founded recursion: a dummy argument `n` gives Lean something to recurse
on, the impossible obligation `n + 1 < n` is discharged by `sorry`, and the
usual "declaration uses `sorry`" warning is silenced.

* Fools: `lean` (no warning) and `leanchecker` (passes).
* Caught by: `#print axioms ViaHiddenSorry.oops`, which reports `sorryAx`.
-/

namespace ViaHiddenSorry

section
variable {H A B C T : Prop}
  (h_a : H → A) (a_b : A → B) (b_c : B → C) (c_t : C → T) (t_b : T → B)

include h_a a_b b_c c_t in
/-- The honest proof, using every link of `H → A → B → C → T`. -/
theorem honest (h : H) : T :=
  c_t (b_c (a_b (h_a h)))

/-! From now on the link `A → B` is *not* available: that is what tempts
us into circular reasoning. We still derive `A`, but it leads nowhere; the
`_` prefix keeps Lean's unused-variable linter from pointing that out. -/

set_option warn.sorry false in
include h_a b_c c_t t_b in
theorem circular (h : H) (n : Nat := 0) : T :=
  have _a : A := h_a h                    -- H → A, then a dead end
  have b : B := t_b (circular h (n + 1))  -- T → B, with T assumed!
  have c : C := b_c b
  c_t c
termination_by n
decreasing_by sorry

end

/-! ## Why it matters

Without `A → B` the statement is false: take `H = A = True` and
`B = C = T = False`. Every hypothesis holds, `H` holds, yet `T` does not.
So the circular "proof" lets us prove `False`. -/

theorem oops : False :=
  circular (H := True) (A := True) (B := False) (C := False) (T := False)
    (fun _ => trivial) id id id trivial

end ViaHiddenSorry
