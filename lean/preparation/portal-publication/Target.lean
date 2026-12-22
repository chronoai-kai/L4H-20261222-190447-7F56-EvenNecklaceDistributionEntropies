import Mathlib

/-- Shannon entropy in nats of the image of a finite mass function `p` on `Ω` under a map `f`:
the sum over the values `y` of `negMulLog` of the total mass of the fibre of `y`, so that
`negMulLog 0 = 0` as in the convention of Section 2 of the edition. -/
noncomputable def entropyOfMap {Ω β : Type} [Fintype Ω] [Fintype β] [DecidableEq β]
    (p : Ω → ℝ) (f : Ω → β) : ℝ :=
  ∑ y : β, Real.negMulLog (∑ ω ∈ Finset.univ.filter (fun ω => f ω = y), p ω)

/-- The `n`-necklace law of Section 3 and Section 8 of the edition: the pair `(a, b)` takes values
in `Fin n`, with mass `1 / (2 n)` when `b = a` or `b = a + 1` modulo `n`, and mass zero otherwise. -/
noncomputable def necklaceLaw (n : ℕ) (x : Fin n × Fin n) : ℝ :=
  if x.2.val = x.1.val ∨ x.2.val = (x.1.val + 1) % n then 1 / (2 * (n : ℝ)) else 0

/-- Section 8 of the edition, second paragraph: for every even `n ≥ 4`, under the `n`-necklace law
both `a` and `b` are uniform on `n` values, the pair `(a, b)` is uniform on its `2 n` values of
positive mass, `H(a) = H(b) = log n` and `H(a b) = log (2 n)` in nats. -/
def wishpool_target_prop : Prop :=
  ∀ n : ℕ, 4 ≤ n → Even n →
    (∀ a : Fin n, ∑ b : Fin n, necklaceLaw n (a, b) = 1 / (n : ℝ)) ∧
    (∀ b : Fin n, ∑ a : Fin n, necklaceLaw n (a, b) = 1 / (n : ℝ)) ∧
    (Finset.univ.filter (fun x : Fin n × Fin n => 0 < necklaceLaw n x)).card = 2 * n ∧
    entropyOfMap (necklaceLaw n) (fun x => x.1) = Real.log n ∧
    entropyOfMap (necklaceLaw n) (fun x => x.2) = Real.log n ∧
    entropyOfMap (necklaceLaw n) (fun x => x) = Real.log (2 * n)
