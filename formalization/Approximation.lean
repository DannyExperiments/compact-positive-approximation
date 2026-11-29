import Std

namespace Approximation

/-- Positivity of a finite-tail block is preserved by average completion. -/
theorem nonnegative_completion (a b : Rat) (ha : 0 ≤ a) (hb : 0 ≤ b) :
    0 ≤ (a + b) / 2 := by grind

/-- Upper bounds for the two witness vectors must satisfy these three inequalities. -/
def Upper (a b t : Rat) : Prop := 1 ≤ a ∧ 1 ≤ b ∧ 1 / 2 ≤ t

theorem spike_upper : Upper 1 1 (1 / 2) := by
  unfold Upper
  grind

/-- A putative least bound is squeezed between the witnesses and the local spike. -/
theorem least_coordinates (a b t : Rat) (above : Upper a b t)
    (a_le : a ≤ 1) (b_le : b ≤ 1) (t_le : t ≤ 1 / 2) :
    a = 1 ∧ b = 1 ∧ t = 1 / 2 := by
  unfold Upper at above
  grind

/-- The forced tail cannot also be the prescribed average of the forced heads. -/
theorem no_average_of_least_coordinates (a b t : Rat) (above : Upper a b t)
    (a_le : a ≤ 1) (b_le : b ≤ 1) (t_le : t ≤ 1 / 2) :
    t ≠ (a + b) / 2 := by
  obtain ⟨rfl, rfl, rfl⟩ := least_coordinates a b t above a_le b_le t_le
  grind

#print axioms nonnegative_completion
#print axioms spike_upper
#print axioms no_average_of_least_coordinates

end Approximation
