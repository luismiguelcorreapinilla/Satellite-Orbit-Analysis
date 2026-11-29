
import Mathlib

-- Parámetro orbital p, excentricidad e
-- y coseno de la anomalía verdadera.
def orbitalRadius (p e cosNu : ℝ) : ℝ :=
  p / (1 + e * cosNu)

-- El denominador de la ecuación orbital es positivo
-- para una órbita elíptica.
theorem orbital_denominator_positive
    (e cosNu : ℝ)
    (he0 : 0 ≤ e)
    (he1 : e < 1)
    (hcos : -1 ≤ cosNu) :
    0 < 1 + e * cosNu := by
  have hmul : -e ≤ e * cosNu := by
    nlinarith
  linarith

-- El radio orbital es positivo si p es positivo.
theorem orbital_radius_positive
    (p e cosNu : ℝ)
    (hp : 0 < p)
    (he0 : 0 ≤ e)
    (he1 : e < 1)
    (hcos : -1 ≤ cosNu) :
    0 < orbitalRadius p e cosNu := by
  unfold orbitalRadius
  apply div_pos hp
  exact orbital_denominator_positive e cosNu he0 he1 hcos

-- Distancia en el periapsis.
def periapsisRadius (p e : ℝ) : ℝ :=
  p / (1 + e)

-- Distancia en el apoapsis.
def apoapsisRadius (p e : ℝ) : ℝ :=
  p / (1 - e)
