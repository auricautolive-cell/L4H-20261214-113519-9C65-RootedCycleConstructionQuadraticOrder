import Target

theorem wishpool_solution : wishpool_target_prop := by
  intro t ht
  dsimp only
  have hs : 0 < t ^ 2 := pow_pos ht 2
  have hn : soltesGeneratedN t - 1 = 6 * soltesGeneratedK t + 5 := by
    unfold soltesGeneratedN soltesGeneratedK
    omega
  have hr : soltesGeneratedR t = 2 * soltesGeneratedK t + 2 := by
    unfold soltesGeneratedR soltesGeneratedK
    omega
  simp only [BouquetVertex, Fintype.card_option, Fintype.card_sum, Fintype.card_prod,
    Fintype.card_fin, hn, hr]
  ring
