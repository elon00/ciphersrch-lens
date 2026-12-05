-- Grounded in ciphersrch-lens (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def ciphersrch_lensUnitCostWei : Nat := 100000
def ciphersrch_lensMaxCap : Nat := 10000
def ciphersrch_lensDecimals : Nat := 18
inductive CiphersrchLensErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
