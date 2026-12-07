From Stdlib Require Import Arith.

Theorem add_comm_example : forall n m : nat, n + m = m + n.
Proof. apply Nat.add_comm. Qed.
