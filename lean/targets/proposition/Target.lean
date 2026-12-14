import Mathlib

/-- The radix-r congruence speed at positive height b equals v. -/
def TetrationSpeedAt (r a b v : ℕ) : Prop :=
  1 ≤ b ∧ ∃ n : ℕ,
    Nat.ModEq (r ^ n) (hyperoperation 4 a (b - 1)) (hyperoperation 4 a b) ∧
    ¬ Nat.ModEq (r ^ (n + 1)) (hyperoperation 4 a (b - 1)) (hyperoperation 4 a b) ∧
    Nat.ModEq (r ^ (n + v)) (hyperoperation 4 a b) (hyperoperation 4 a (b + 1)) ∧
    ¬ Nat.ModEq (r ^ (n + v + 1)) (hyperoperation 4 a b) (hyperoperation 4 a (b + 1))

/-- The source's eventual fixed value, without choosing an undefined minimum height. -/
def TetrationConstantSpeed (r a v : ℕ) : Prop :=
  ∃ B : ℕ, 1 ≤ B ∧ ∀ b : ℕ, B ≤ b → TetrationSpeedAt r a b v

/-- The speeds of a and of all its distinct prime divisors exist with these values. -/
def TetrationSourceSpeeds (r a v : ℕ) (w : ℕ → ℕ) : Prop :=
  TetrationConstantSpeed r a v ∧
    ∀ p : ℕ, p ∈ a.primeFactors → TetrationConstantSpeed r p (w p)

/-- Conjecture 3.1, equation (3.4), composite squarefree branch only.
The minimum is expressed by an attaining prime divisor and its defining inequalities.
Existence of the source's implicit fixed speeds is part of the assertion. -/
def wishpool_target_prop : Prop :=
  ∀ r : ℕ, 1 < r → Squarefree r → ¬ Nat.Prime r →
    ∀ a : ℕ, 1 < a → ¬ r ∣ a →
      (∃ (v : ℕ) (w : ℕ → ℕ), TetrationSourceSpeeds r a v w) ∧
      ∀ (v : ℕ) (w : ℕ → ℕ), TetrationSourceSpeeds r a v w →
        ∃ p : ℕ, p ∈ a.primeFactors ∧
          (∀ q : ℕ, q ∈ a.primeFactors → w p ≤ w q) ∧ w p ≤ v
