-- Grounded in lexicon (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def lexiconUnitCostWei : Nat := 100000
def lexiconMaxCap : Nat := 10000
def lexiconDecimals : Nat := 18
inductive LexiconErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
