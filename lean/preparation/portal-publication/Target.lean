import Mathlib

def wishpool_target_prop : Prop :=
  ∃ bound : {d : ℕ // 2 < d} → NNReal,
    ∀ d : {d : ℕ // 2 < d},
      let factor (word : ℕ → Fin d.val) (start length : ℕ) : List (Fin d.val) :=
        (List.range length).map (fun i => word (start + i))
      let palindromeExtension (initial candidate : List (Fin d.val)) : Prop :=
        candidate.reverse = candidate ∧
          ∃ tail : List (Fin d.val), candidate = initial ++ tail
      let isStandard (delta standard : ℕ → Fin d.val) : Prop :=
        ∃ central : ℕ → List (Fin d.val),
          central 0 = [] ∧
          (∀ k : ℕ,
            let nextPrefix := central k ++ [delta k]
            palindromeExtension nextPrefix (central (k + 1)) ∧
              ∀ candidate : List (Fin d.val), palindromeExtension nextPrefix candidate →
                (central (k + 1)).length ≤ candidate.length) ∧
          ∀ k : ℕ, factor standard 0 (central k).length = central k
      let sameFactors (word standard : ℕ → Fin d.val) : Prop :=
        ∀ w : List (Fin d.val),
          (∃ start : ℕ, factor word start w.length = w) ↔
            (∃ start : ℕ, factor standard start w.length = w)
      let belongs (word : ℕ → Fin d.val) : Prop :=
        ∃ delta standard : ℕ → Fin d.val, ∃ quotients boundaries : ℕ → ℕ,
          boundaries 0 = 0 ∧
          (∀ k : ℕ, 0 < quotients k ∧ boundaries (k + 1) = boundaries k + quotients k) ∧
          (∀ k i : ℕ, boundaries k ≤ i → i < boundaries (k + 1) → (delta i).val = k % d.val) ∧
          (∀ N : ℕ, ∃ k : ℕ, N ≤ k ∧ 3 ≤ quotients k) ∧
          isStandard delta standard ∧ sameFactors word standard
      let dio (word : ℕ → Fin d.val) : ENNReal :=
        sSup { threshold : ENNReal |
          ∀ N : ℕ, ∃ length offset period : ℕ,
            N ≤ length ∧ 0 < period ∧ offset + period ≤ length ∧
            (∀ i : ℕ, offset + i + period < length →
              word (offset + i + period) = word (offset + i)) ∧
            threshold ≤ (length : ENNReal) / (↑(offset + period) : ENNReal) }
      (∀ word : ℕ → Fin d.val, belongs word → (bound d : ENNReal) ≤ dio word) ∧
        ∀ ε : NNReal, 0 < ε → ∃ word : ℕ → Fin d.val,
          belongs word ∧ dio word < (↑(bound d + ε) : ENNReal)
