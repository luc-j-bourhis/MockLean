-- Circular_sorry.lean : same mock paper, but the circular step is "fixed" with sorry.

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
axiom A_T_to_B : A → T → B

theorem A_thm : A := H_to_A H_holds
theorem B_thm : B := sorry   -- the loop is cut here by an unproven claim
theorem C_thm : C := B_to_C B_thm
theorem T_thm : T := C_to_T C_thm

#print axioms T_thm