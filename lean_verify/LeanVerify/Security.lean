import LeanVerify.Invariants
namespace LeanVerify
theorem nist_info_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : nist_infoMint st amt val = none := by
  simp [nist_infoMint, hLock]

theorem nist_info_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * nist_infoUnitCostWei) : nist_infoMint st amt val = none := by
  unfold nist_infoMint
  simp [Nat.not_le_of_lt hUnder]

theorem nist_info_zero_owner_rejected (st : ContractState) :
    nist_infoAcceptOwner st 0 = none := by
  simp [nist_infoAcceptOwner]
end LeanVerify
