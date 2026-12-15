-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233152Column

open D5.S3.Combinatorics.TraceAvoidingArrays

private theorem hardinA233152Count_eq (n : ℕ) :
    hardinA233152Count n = HardinA233152Column.T5 n := by
  unfold hardinA233152Count HardinA233152Column.T5
  apply congrArg Finset.card
  apply Finset.ext
  intro f
  have legal_iff : hardinA233152Legal f ↔ HardinA233155RowTransfer.Legal f := by
    unfold hardinA233152Legal HardinA233155RowTransfer.Legal
      HardinA233155RowTransfer.rowLegal HardinA233155RowTransfer.compatible
    exact Iff.rfl
  constructor
  · intro hf
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ f, ?_⟩
    exact legal_iff.mp (Finset.mem_filter.mp hf).2
  · intro hf
    refine Finset.mem_filter.mpr ⟨Finset.mem_univ f, ?_⟩
    exact legal_iff.mpr (Finset.mem_filter.mp hf).2

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  rw [hardinA233152Count_eq (n + 3), hardinA233152Count_eq (n + 2),
    hardinA233152Count_eq (n + 1)]
  exact HardinA233152Column.result n
