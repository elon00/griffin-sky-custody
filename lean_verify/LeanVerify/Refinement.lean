import LeanVerify.Correctness
namespace LeanVerify
def griffin_sky_custodyInit : ContractState :=
  { owner := 1, pendingOwner := 2, locked := 1, totalSupply := 0, senderBalance := 0 }
example : (griffin_sky_custodyMint griffin_sky_custodyInit 2 (2 * griffin_sky_custodyUnitCostWei)).isSome = true := by decide
example : griffin_sky_custodyMint { griffin_sky_custodyInit with locked := 2 } 1 griffin_sky_custodyUnitCostWei = none := by decide
example : griffin_sky_custodyAcceptOwner griffin_sky_custodyInit 0 = none := by decide
end LeanVerify
