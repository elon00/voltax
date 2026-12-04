-- Grounded in voltax (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def voltaxUnitCostWei : Nat := 100000
def voltaxMaxCap : Nat := 10000
def voltaxDecimals : Nat := 18
inductive VoltaxErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
