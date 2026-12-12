-- trureturing-ref: 5f1bb01d92f79c036c93b564d2a7931573620ef4
import Target
import D5.S3.Quantum.QuantumChannels.FractionalEvolutionPhaseObstruction

theorem wishpool_disproof : ¬ wishpool_target_prop := by
  intro h
  apply Trureturing.OpenProblems.FractionalEvolutionPhase.result
  obtain ⟨C, hC, existsCircuit⟩ := h
  refine ⟨C, hC, ?_⟩
  intro t δ ε ht ht' hδ hδ' hε hε' d hd
  obtain ⟨m, N, W, negative, hN, hSuccess⟩ :=
    existsCircuit t δ ε ht ht' hδ hδ' hε hε' d hd
  let A : Trureturing.OpenProblems.FractionalEvolutionPhase.Circuit d m N :=
    ⟨W, negative⟩
  refine ⟨m, N, A, hN, ?_⟩
  change OrdinaryFractionalEvolution.Successful W negative t δ ε
  exact hSuccess
