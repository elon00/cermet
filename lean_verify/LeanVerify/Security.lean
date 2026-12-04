import LeanVerify.Invariants
namespace LeanVerify
theorem cermet_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : cermetMint st amt val = none := by
  simp [cermetMint, hLock]

theorem cermet_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * cermetUnitCostWei) : cermetMint st amt val = none := by
  unfold cermetMint
  simp [Nat.not_le_of_lt hUnder]

theorem cermet_zero_owner_rejected (st : ContractState) :
    cermetAcceptOwner st 0 = none := by
  simp [cermetAcceptOwner]
end LeanVerify
