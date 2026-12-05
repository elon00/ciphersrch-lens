import LeanVerify.Invariants
namespace LeanVerify
theorem ciphersrch_lens_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : ciphersrch_lensMint st amt val = none := by
  simp [ciphersrch_lensMint, hLock]

theorem ciphersrch_lens_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * ciphersrch_lensUnitCostWei) : ciphersrch_lensMint st amt val = none := by
  unfold ciphersrch_lensMint
  simp [Nat.not_le_of_lt hUnder]

theorem ciphersrch_lens_zero_owner_rejected (st : ContractState) :
    ciphersrch_lensAcceptOwner st 0 = none := by
  simp [ciphersrch_lensAcceptOwner]
end LeanVerify
