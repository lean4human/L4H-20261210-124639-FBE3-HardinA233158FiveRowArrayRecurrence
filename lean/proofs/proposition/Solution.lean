-- trureturing-ref: 1161e97e2525bf5f234321685d4420c8c52f30a4
import Target
import D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233158Row

private theorem hardin233158_count_eq_upstream (n : ℕ) :
    hardin233158Count n = D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233158Row.U5 n := by
  classical
  change Nat.card {f : Fin 5 × Fin n → Fin 3 //
    D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233155RowTransfer.Legal f} = _
  rw [D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233158Row.U5,
    D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233155RowTransfer.T,
    ← Fintype.card_subtype, ← Nat.card_eq_fintype_card]

theorem wishpool_solution : wishpool_target_prop := by
  intro n
  simpa only [hardin233158_count_eq_upstream] using
    (D5.S3.Combinatorics.TraceAvoidingArrays.HardinA233158Row.result n)
