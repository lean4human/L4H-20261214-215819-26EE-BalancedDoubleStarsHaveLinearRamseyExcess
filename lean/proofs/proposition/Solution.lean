-- trureturing-ref: 6d94a047e581fac2102281f0aa115e7f82abe055
import Target
import D5.S3.Combinatorics.Graph.BalancedDoubleStars.BlowupLowerBound

open SimpleGraph D5.S3.Combinatorics.Graph.BalancedDoubleStars

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  refine ⟨(2 : ℝ) / 13, by norm_num, 13, by decide, ?_⟩
  intro a ha
  let n : ℕ := 2 * a + 1 + (2 * a + 1) / 13
  obtain ⟨hn, hratio, χ, havoids⟩ := exists_blowup_linear_excess a ha
  change 28 * a < 13 * (n + 1) at hratio
  refine ⟨n, hn, ?_, χ, ?_⟩
  · have hratioReal : (28 : ℝ) * (a : ℝ) < 13 * ((n : ℝ) + 1) := by
      exact_mod_cast hratio
    linarith
  · rintro ⟨c, f, hf⟩
    apply havoids
    refine ⟨c, f, map_le_iff_le_comap.mpr ?_⟩
    intro u v huv
    exact ((χ.labelGraph c).compl_adj _ _).mpr
      ⟨fun h => huv.ne (f.injective h), hf u v huv⟩
