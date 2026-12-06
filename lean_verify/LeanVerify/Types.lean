-- Grounded in griffin-sky-custody (contracts/QmoosaLaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def griffin_sky_custodyUnitCostWei : Nat := 100000
def griffin_sky_custodyMaxCap : Nat := 10000
def griffin_sky_custodyDecimals : Nat := 18
inductive GriffinSkyCustodyErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
