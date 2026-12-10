-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233152Column

private theorem hardinA233152Count_eq (n : ℕ) :
    hardinA233152Count n =
      D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233152Column.T5 n := by
  unfold hardinA233152Count D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233152Column.T5
  apply congrArg Finset.card
  apply Finset.ext
  intro f
  simpa only [Finset.mem_filter, Finset.mem_univ, true_and] using
    (Iff.rfl : hardinA233152Legal f ↔
      D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233155RowTransfer.Legal f)

theorem wishpool_solution : wishpool_target_prop := by
  unfold wishpool_target_prop
  intro n
  simpa only [hardinA233152Count_eq] using
    (D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233152Column.result n)
