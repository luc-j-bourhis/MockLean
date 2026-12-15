# Mock example of circular reasoning rejected by Lean

I used `elan`, with the default toolchain.

I wrote two files.

* "circular-reasoning.lean" is a straightforward chain of logical deductions where one intermediate step assumes the final result.
* "circular-reasoning-bis.lean" is a version where I tried to be sneaky by using `sorry` to hide the problem.

Here is now a command-line session illustrating how Lean fails the files.

```
% lean circular-reasoning.lean
circular-reasoning.lean:20:28: error(lean.unknownIdentifier): Unknown identifier `T_thm`
'T_thm' depends on axioms: [B_to_C, C_to_T, T_to_B, sorryAx]

% lean circular-reasoning-bis.lean
circular-reasoning-bis.lean:18:8: warning: declaration uses `sorry`
'T_thm' depends on axioms: [B_to_C, C_to_T, sorryAx]
```
