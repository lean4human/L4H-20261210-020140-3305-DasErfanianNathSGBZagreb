-- trureturing-ref: 127a4c4469f9961df7d842b65d95551a569210a7
import Target
import D5.S3.Combinatorics.Graph.SubgroupGenerating.ZagrebInequality

theorem wishpool_solution : wishpool_target_prop := by
  intro G group finite
  with_unfolding_all
    exact D5.S3.Combinatorics.Graph.SubgroupGenerating.ZagrebInequality.hansen_vukicevic (G := G)
