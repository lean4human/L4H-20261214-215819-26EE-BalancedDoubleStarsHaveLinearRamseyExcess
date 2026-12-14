import Mathlib

def wishpool_target_prop : Prop :=
  let vertices (a : ℕ) := Bool ⊕ (Fin a ⊕ Fin a)
  let adjacent (a : ℕ) (u v : vertices a) : Prop :=
    match u, v with
    | .inl b, .inl d => b ≠ d
    | .inl b, .inr (.inl _) | .inr (.inl _), .inl b => b = false
    | .inl b, .inr (.inr _) | .inr (.inr _), .inl b => b = true
    | .inr _, .inr _ => False
  ∃ δ : ℝ, 0 < δ ∧
    ∃ a₀ : ℕ, 1 ≤ a₀ ∧
      ∀ a : ℕ, a₀ ≤ a →
        ∃ n : ℕ, 2 * a + 2 < n ∧ (2 + δ) * (a : ℝ) ≤ (n : ℝ) + 1 ∧
          ∃ χ : SimpleGraph.TopEdgeLabeling (Fin n) (Fin 3),
            ¬ (∃ (c : Fin 3) (f : vertices a ↪ Fin n),
              ∀ u v : vertices a, adjacent a u v → ¬ (χ.labelGraph c).Adj (f u) (f v))
