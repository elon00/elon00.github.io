-- Grounded in elon00.github.io (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def elon00_github_ioUnitCostWei : Nat := 100000
def elon00_github_ioMaxCap : Nat := 10000
def elon00_github_ioDecimals : Nat := 18
inductive Elon00GithubIoErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
