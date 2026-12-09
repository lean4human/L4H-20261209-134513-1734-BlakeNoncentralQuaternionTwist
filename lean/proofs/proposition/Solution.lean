-- trureturing-ref: 0bfd2147cbda680ea2e9b4872abf86ad8ca7d1e5
import Target
import D5.S3.Combinatorics.QuaternionSequences.BlakeConjecture52

theorem wishpool_solution : wishpool_target_prop := by
  intro M hM s hs u hu hzero
  obtain ⟨τ, _, _, hOffPeriod, hNonzero⟩ :=
    D5.S3.Combinatorics.QuaternionSequences.BlakeConjecture52.blake_conjecture_5_2 hM s hs u hu
  exact hNonzero (hzero τ hOffPeriod)
