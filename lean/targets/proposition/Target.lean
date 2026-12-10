import Mathlib

open scoped Classical

/-- The two vertex parts are all ordered pairs and all subgroups. -/
abbrev SGBZagreb.Vertex (G : Type) [Group G] := (G × G) ⊕ Subgroup G

/-- Each pair is joined to the subgroup it generates. -/
def SGBZagreb.graph (G : Type) [Group G] : SimpleGraph (SGBZagreb.Vertex G) where
  Adj x y := match x, y with
    | .inl p, .inr H => Subgroup.closure ({p.1, p.2} : Set G) = H
    | .inr H, .inl p => Subgroup.closure ({p.1, p.2} : Set G) = H
    | _, _ => False
  symm := ⟨by intro x y; cases x <;> cases y <;> exact id⟩
  loopless := ⟨by intro x; cases x <;> exact id⟩

noncomputable def SGBZagreb.subgroupFintype (G : Type) [Group G] [Fintype G] :
    Fintype (Subgroup G) := by
  classical
  exact Fintype.ofInjective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective

/-- The first Zagreb index sums squared degrees over all vertices. -/
noncomputable def SGBZagreb.firstZagreb {V : Type} [Fintype V] (g : SimpleGraph V) : ℝ := by
  classical
  exact ∑ v : V, (g.degree v : ℝ)^2

/-- The product of the two vertex degrees is independent of their order. -/
noncomputable def SGBZagreb.endpointProduct {V : Type} [Fintype V]
    (g : SimpleGraph V) : Sym2 V → ℝ := by
  classical
  exact Sym2.lift ⟨fun u v => (g.degree u : ℝ) * (g.degree v : ℝ), fun _ _ => mul_comm _ _⟩

/-- The second Zagreb index sums the degree products over the unordered edges. -/
noncomputable def SGBZagreb.secondZagreb {V : Type} [Fintype V] (g : SimpleGraph V) : ℝ := by
  classical
  exact ∑ e ∈ g.edgeFinset, SGBZagreb.endpointProduct g e

/-- The universal inequality underlying Das, Erfanian and Nath's Problem 3.10. -/
def wishpool_target_prop : Prop :=
  ∀ (G : Type) [Group G] [Fintype G],
    letI : Fintype (Subgroup G) := SGBZagreb.subgroupFintype G
    SGBZagreb.firstZagreb (SGBZagreb.graph G) / (Fintype.card (SGBZagreb.Vertex G) : ℝ) ≤
      SGBZagreb.secondZagreb (SGBZagreb.graph G) /
        ((SGBZagreb.graph G).edgeFinset.card : ℝ)
