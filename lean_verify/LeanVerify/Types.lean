-- Grounded in cermet (contracts/LaunchpadToken.sol, contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def cermetUnitCostWei : Nat := 1
def cermetMaxCap : Nat := 10000
def cermetDecimals : Nat := 9
inductive CermetErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
