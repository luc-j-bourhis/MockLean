-- Circular.lean : a mock "paper" with chain H → A → B → C → T,
-- where B's justification secretly uses T (the fallacious T → B step).

opaque H : Prop
opaque A : Prop
opaque B : Prop
opaque C : Prop
opaque T : Prop

-- Correct inference steps:
axiom H_holds : H
axiom H_to_A  : H → A
axiom B_to_C  : B → C
axiom C_to_T  : C → T
-- The fallacious step: B is derived from A *and from T itself*.
axiom T_to_B : T → B

-- Attempt to write the proofs in the paper's order:
theorem A_thm : A := H_to_A H_holds
theorem B_thm : B := T_to_B T_thm   -- ERROR: T_thm does not exist yet
theorem C_thm : C := B_to_C B_thm
theorem T_thm : T := C_to_T C_thm

#print axioms T_thm
