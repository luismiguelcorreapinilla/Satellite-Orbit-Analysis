import Mathlib.Basic.Real.Basic
import Mathlib.Analysis.Real.Sqrt
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic

/-- An elliptic orbit described by its semi-major axis and eccentricity. -/
structure EllipticOrbit where
  a : ℝ
  e : ℝ
  a_pos : 0 < a
  e_nonneg : 0 ≤ e
  e_lt_one : e < 1

/-- Polar equation of an elliptic orbit, with the central body at one focus. -/
noncomputable def EllipticOrbit.radius
    (orbit : EllipticOrbit) (θ : ℝ) : ℝ :=
  orbit.a * (1 - orbit.e ^ 2) /
    (1 + orbit.e * Real.cos θ)

/-- The orbital radius is strictly positive for every angle. -/
theorem elliptic_orbit_radius_positive
    (orbit : EllipticOrbit) (θ : ℝ) :
    0 < orbit.radius θ := by
  unfold EllipticOrbit.radius
  have h_e_sq : orbit.e ^ 2 < 1 := by
    nlinarith [orbit.e_nonneg, orbit.e_lt_one]
  have h_cos : -1 ≤ Real.cos θ :=
    Real.neg_one_le_cos θ
  have h_den :
      0 < 1 + orbit.e * Real.cos θ := by
    nlinarith [orbit.e_nonneg, h_cos]
  have h_num :
      0 < orbit.a * (1 - orbit.e ^ 2) := by
    apply mul_pos
    · exact orbit.a_pos
    · linarith
  exact div_pos h_num h_den

/-- Distance at perihelion (true anomaly equal to zero). -/
noncomputable def EllipticOrbit.perihelion
    (orbit : EllipticOrbit) : ℝ :=
  orbit.radius 0

/-- Distance at aphelion (true anomaly equal to pi). -/
noncomputable def EllipticOrbit.aphelion
    (orbit : EllipticOrbit) : ℝ :=
  orbit.radius Real.pi

/-- The perihelion distance is a * (1 - e). -/
theorem perihelion_formula (orbit : EllipticOrbit) :
    orbit.perihelion = orbit.a * (1 - orbit.e) := by
  unfold EllipticOrbit.perihelion EllipticOrbit.radius
  rw [Real.cos_zero]
  have h : 1 + orbit.e ≠ 0 := by
    linarith [orbit.e_nonneg]
  field_simp
  ring

/-- The aphelion distance is a * (1 + e). -/
theorem aphelion_formula (orbit : EllipticOrbit) :
    orbit.aphelion = orbit.a * (1 + orbit.e) := by
  unfold EllipticOrbit.aphelion EllipticOrbit.radius
  rw [Real.cos_pi]
  have hden : 1 + orbit.e * -1 = 1 - orbit.e := by
    ring
  rw [hden]
  have h : 1 - orbit.e ≠ 0 := by
    linarith [orbit.e_lt_one]
  rw [div_eq_iff h]
  ring
