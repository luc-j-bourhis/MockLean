# Mock example of circular reasoning rejected by Lean

I used `elan`, with the default toolchain.

## First attempt

I wrote two files.

* `circular-reasoning.lean` is a straightforward chain of logical deductions where one intermediate step assumes the final result.
* `circular-reasoning-bis.lean` is a version where I tried to be sneaky by using `sorry` to hide the problem.

Here is now a command-line session illustrating how Lean fails the files.

```
% lean circular-reasoning.lean
circular-reasoning.lean:20:28: error(lean.unknownIdentifier): Unknown identifier `T_thm`
'T_thm' depends on axioms: [B_to_C, C_to_T, T_to_B, sorryAx]

% lean circular-reasoning-bis.lean
circular-reasoning-bis.lean:18:8: warning: declaration uses `sorry`
'T_thm' depends on axioms: [B_to_C, C_to_T, sorryAx]
```

## Second attempt

I asked Opus 5.5 to try hard to make a circular proof. Eventually, I directed it to produce two files.

* `CircularViaUnsafe.lean`, with an invalid step
* `CircularViaHiddenSorry.lean`, with a buried `Sorry` (same idea as the first attempt)

as well as a separate `Check.lean` with print statements to expose problems.

The version using `Sorry` compiles and checks but the `Check.lean` exposes it.

```
> leanchecker CircularViaUnsafe
leanchecker found a problem in CircularViaUnsafe
uncaught exception: while replaying declaration 'ViaUnsafe.circular':
(kernel) unknown constant 'ViaUnsafe.circularUnsafe'

> leanchecker CircularViaHiddenSorry

> lean Check.lean
'ViaHiddenSorry.oops' depends on axioms: [sorryAx]
'ViaUnsafe.oops' does not depend on any axioms
```
