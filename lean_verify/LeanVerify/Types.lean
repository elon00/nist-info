-- Grounded in nist-info (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol, scripts/rea_inspector.py)
namespace LeanVerify
def nist_infoUnitCostWei : Nat := 100000
def nist_infoMaxCap : Nat := 10000
def nist_infoDecimals : Nat := 18
inductive NistInfoErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
