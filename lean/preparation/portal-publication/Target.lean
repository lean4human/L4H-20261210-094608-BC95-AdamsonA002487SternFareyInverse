import Mathlib.Data.Nat.Log
import Mathlib.Tactic.Linarith

/-- Stern's diatomic sequence. -/
def adamsonA002487Stern (n : ℕ) : ℕ :=
  if n = 0 then 0
  else if n = 1 then 1
  else if n % 2 = 0 then adamsonA002487Stern (n / 2)
  else adamsonA002487Stern (n / 2) + adamsonA002487Stern (n / 2 + 1)
termination_by n

/-- Add the numerator and denominator coordinates. -/
def adamsonA002487Mediant (a b : ℕ × ℕ) : ℕ × ℕ := (a.1 + b.1, a.2 + b.2)

/-- The full mediant row at level `m`, at positions 0 through `2^m`. -/
def adamsonA002487FareyRow : ℕ → ℕ → ℕ × ℕ
  | 0, j => if j = 0 then (0, 1) else (1, 1)
  | m + 1, j =>
    if j % 2 = 0 then adamsonA002487FareyRow m (j / 2)
    else adamsonA002487Mediant (adamsonA002487FareyRow m (j / 2)) (adamsonA002487FareyRow m (j / 2 + 1))

/-- List the two endpoints first, followed by new mediants in row order. -/
def adamsonA002487FareyEntry (r : ℕ) : ℕ × ℕ :=
  if r = 0 then (0, 1)
  else if r = 1 then (1, 1)
  else
    let m := Nat.log 2 (r - 1)
    let k := r - 1 - 2 ^ m
    adamsonA002487FareyRow (m + 1) (2 * k + 1)

def adamsonA002487FareyNum (r : ℕ) : ℕ := (adamsonA002487FareyEntry r).1

def adamsonA002487FareyDen (r : ℕ) : ℕ := (adamsonA002487FareyEntry r).2

/-- Adamson's modular inverse conjecture for positive indices. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 0 < n →
    adamsonA002487Stern n * adamsonA002487FareyNum (n + 1) % adamsonA002487FareyDen (n + 1) = 1 % adamsonA002487FareyDen (n + 1)
