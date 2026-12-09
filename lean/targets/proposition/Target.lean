import Mathlib

open MeasureTheory Set
open scoped BigOperators ENNReal NNReal

def siudzinskaPauliBoxRegion (d : ℕ) : Set (Fin (d + 1) → ℝ) :=
  {x | ∀ i, -1 / ((d : ℝ) - 1) ≤ x i ∧ x i ≤ 1}

def siudzinskaPauliCPRegion (d : ℕ) : Set (Fin (d + 1) → ℝ) :=
  {x | -1 / ((d : ℝ) - 1) ≤ ∑ i, x i ∧ ∀ j, ∑ i, x i ≤ 1 + (d : ℝ) * x j}

def siudzinskaPauliGeneratorRegion (d : ℕ) : Set (Fin (d + 1) → ℝ) :=
  siudzinskaPauliCPRegion d ∩ {x | ∀ i, 0 ≤ x i}

def siudzinskaPauliEBRegion (d : ℕ) : Set (Fin (d + 1) → ℝ) :=
  siudzinskaPauliGeneratorRegion d ∩ {x | ∑ i, x i ≤ 1}

noncomputable def siudzinskaPauliVolume (d : ℕ) (s : Set (Fin (d + 1) → ℝ)) : ℝ :=
  (Real.sqrt ((d : ℝ) - 1) / (d : ℝ)) ^ (d + 1) * (volume s).toReal
/-- The three conjectured ratios in Siudzińska, arXiv:2002.04657v2, §4.2. -/
def wishpool_target_prop : Prop :=
  ∀ d : ℕ, 2 ≤ d →
    siudzinskaPauliVolume d (siudzinskaPauliCPRegion d) / siudzinskaPauliVolume d (siudzinskaPauliBoxRegion d) =
        (d : ℝ) / ((d + 1).factorial : ℝ) ∧
    siudzinskaPauliVolume d (siudzinskaPauliGeneratorRegion d) / siudzinskaPauliVolume d (siudzinskaPauliCPRegion d) =
        (((d : ℝ) ^ 2 - 1) / (d : ℝ) ^ 2) * (((d : ℝ) - 1) / (d : ℝ)) ^ d ∧
    siudzinskaPauliVolume d (siudzinskaPauliEBRegion d) / siudzinskaPauliVolume d (siudzinskaPauliGeneratorRegion d) =
        1 / ((d : ℝ) + 1)
