-- Grounded in microtip-kit (contracts/core/BaseDappContract.sol, contracts/interfaces/IBaseDapp.sol, test/BaseDappContract.t.sol)
namespace LeanVerify
def microtip_kitUnitCostWei : Nat := 100000
def microtip_kitMaxCap : Nat := 10000
def microtip_kitDecimals : Nat := 18
inductive MicrotipKitErr where
  | ok | unauthorized | reentrancyDetected | zeroAddress | underpaid | capExceeded
  deriving Repr, DecidableEq
end LeanVerify
