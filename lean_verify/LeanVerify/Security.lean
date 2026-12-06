import LeanVerify.Invariants
namespace LeanVerify
theorem griffin_sky_custody_reentrancy_blocked (st : ContractState) (amt val : Nat)
    (hLock : st.locked != 1) : griffin_sky_custodyMint st amt val = none := by
  simp [griffin_sky_custodyMint, hLock]

theorem griffin_sky_custody_underpaid_rejected (st : ContractState) (amt val : Nat)
    (hUnder : val < amt * griffin_sky_custodyUnitCostWei) : griffin_sky_custodyMint st amt val = none := by
  unfold griffin_sky_custodyMint
  simp [Nat.not_le_of_lt hUnder]

theorem griffin_sky_custody_zero_owner_rejected (st : ContractState) :
    griffin_sky_custodyAcceptOwner st 0 = none := by
  simp [griffin_sky_custodyAcceptOwner]
end LeanVerify
