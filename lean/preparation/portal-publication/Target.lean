import Mathlib

open SimpleGraph
open scoped Sym2

def soltesGeneratedN (t : ℕ) : ℕ := 18 * t^2

def soltesGeneratedK (t : ℕ) : ℕ := 3 * t^2 - 1

def soltesGeneratedR (t : ℕ) : ℕ := 6 * t^2

abbrev BouquetVertex (k n r : ℕ) :=
  Option ((Fin k × Fin (n-1)) ⊕ Fin r)

def wishpool_target_prop : Prop :=
  ∀ t : ℕ, 0 < t →
    let n := soltesGeneratedN t
    let k := soltesGeneratedK t
    let r := soltesGeneratedR t
    Fintype.card (BouquetVertex k n r) = 6*k^2 + 7*k + 3
