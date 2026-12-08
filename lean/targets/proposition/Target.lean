import Mathlib.Data.List.Palindrome
import Mathlib.Data.Nat.Find
import Mathlib.Data.Nat.BinaryRec

/-- The literal zero-indexed Thue–Morse word, with false = a and true = b. -/
def TMSharp.letter : Nat → Bool :=
  Nat.binaryRec false fun bit _ parity => bit != parity

/-- The length-n prefix, in left-to-right order. -/
def TMSharp.prefix (n : Nat) : List Bool :=
  (List.range n).map (fun i => letter (0 + i))

/-- A decomposition into exactly k nonempty consecutive palindrome pieces. -/
def TMSharp.palFactors (w : List Bool) (k : Nat) : Prop :=
  ∃ ps : List (List Bool), ps.flatten = w ∧ ps.length = k ∧
    ∀ p ∈ ps, p ≠ [] ∧ List.Palindrome p

/-- A piece is a palindrome or is fixed by reversal followed by letter exchange. -/
def TMSharp.allowed (w : List Bool) : Prop :=
  List.Palindrome w ∨ w = w.reverse.map Bool.not

/-- A decomposition into exactly k nonempty consecutive allowed pieces. -/
def TMSharp.mixedFactors (w : List Bool) (k : Nat) : Prop :=
  ∃ ps : List (List Bool), ps.flatten = w ∧ ps.length = k ∧
    ∀ p ∈ ps, p ≠ [] ∧ allowed p

/-- The actual minimum ordinary palindromic length. -/
noncomputable def TMSharp.palLength (w : List Bool) : Nat := by
  classical
  have he : ∃ k, palFactors w k := by
    refine ⟨w.length, w.map (fun a => [a]), ?_, by simp, ?_⟩
    · induction w with
      | nil => rfl
      | cons a w ih => simpa using congrArg (List.cons a) ih
    · intro p hp
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
      exact ⟨by simp, List.Palindrome.singleton a⟩
  exact Nat.find he

/-- The actual minimum mixed palindromic and antipalindromic length. -/
noncomputable def TMSharp.mixedLength (w : List Bool) : Nat := by
  classical
  have he : ∃ k, mixedFactors w k := by
    refine ⟨w.length, w.map (fun a => [a]), ?_, by simp, ?_⟩
    · induction w with
      | nil => rfl
      | cons a w ih => simpa using congrArg (List.cons a) ih
    · intro p hp
      obtain ⟨a, _, rfl⟩ := List.mem_map.mp hp
      exact ⟨by simp, Or.inl (List.Palindrome.singleton a)⟩
  exact Nat.find he

/-- Sharp factor-two comparison, arXiv:1812.00711v2, §6 and Table 1. -/
def wishpool_target_prop : Prop :=
  (∀ n : Nat, 1 ≤ n →
    TMSharp.palLength (TMSharp.prefix n) ≤ 2 * TMSharp.mixedLength (TMSharp.prefix n)) ∧
  (∃ n : Nat, 1 ≤ n ∧
    TMSharp.palLength (TMSharp.prefix n) = 2 * TMSharp.mixedLength (TMSharp.prefix n) ∧
    0 < TMSharp.palLength (TMSharp.prefix n))
