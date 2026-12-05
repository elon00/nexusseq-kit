-- Grounded in nexusseq-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def nexusseq_kitUnitCostWei : Nat := 100000
def nexusseq_kitMaxCap : Nat := 10000
def nexusseq_kitDecimals : Nat := 18
inductive NexusseqKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
