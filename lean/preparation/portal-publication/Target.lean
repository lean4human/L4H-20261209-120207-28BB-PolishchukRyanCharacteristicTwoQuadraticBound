import Mathlib.Algebra.CharP.Defs
import Mathlib.LinearAlgebra.Dimension.DivisionRing
import Mathlib.LinearAlgebra.FiniteDimensional.Defs

universe u

/-- Directed distance in a finite-dimensional subspace lattice. -/
noncomputable def PolishchukRyanCharacteristicTwo.directedDistance
    {k V : Type u} [DivisionRing k] [AddCommGroup V] [Module k V]
    (U Z : Submodule k V) : ℕ :=
  Module.finrank k U - Module.finrank k (U ⊓ Z : Submodule k V)

/-- A finite linear group orbit with the prescribed distances. -/
def PolishchukRyanCharacteristicTwo.HasQuadraticOrbit
    (k V : Type u) [DivisionRing k] [AddCommGroup V] [Module k V] (r : ℕ) : Prop :=
  ∃ (G : Type) (_ : Group G) (_ : Finite G)
    (ρ : G →* (V ≃ₗ[k] V)) (A : Submodule k V),
    let orbit := fun g : G => A.map (ρ g).toLinearMap
    (∃ g h, orbit g ≠ orbit h) ∧
    (∀ g h, orbit g ≠ orbit h → directedDistance (orbit g) (orbit h) = r) ∧
    (∀ W : Submodule k V,
      (∀ g : G, W.map (ρ g).toLinearMap = W) →
      (∀ g : G, directedDistance W (orbit g) ≤ r) →
      ∀ g : G, directedDistance (orbit g) W = r ^ 2)

/-- Quadratic one-sided lower bound at arbitrarily large radii in characteristic two. -/
def wishpool_target_prop : Prop :=
  ∀ (k : Type u) [DivisionRing k] [CharP k 2], ∀ R : ℕ,
    ∃ (r : ℕ) (V : Type u) (_ : AddCommGroup V) (_ : Module k V)
      (_ : FiniteDimensional k V),
      R < r ∧ PolishchukRyanCharacteristicTwo.HasQuadraticOrbit k V r
