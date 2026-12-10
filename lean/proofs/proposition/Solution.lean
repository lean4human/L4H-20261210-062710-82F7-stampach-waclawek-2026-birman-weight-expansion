-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Analytic.SeriesInequalities.StampachWaclawekExpansionRefutation

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply D5.S3.Analytic.SeriesInequalities.StampachWaclawekExpansionRefutation.result
  intro ℓ hℓ p hp
  obtain ⟨c, hc, _, hsum⟩ := h ℓ hℓ p hp
  exact ⟨c, hc, hsum⟩
