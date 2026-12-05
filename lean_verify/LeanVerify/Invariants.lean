import LeanVerify.Transitions
namespace LeanVerify
def paracelsus_aiCurvePrice (supply : Nat) : Nat :=
  paracelsus_aiInitialPrice + paracelsus_aiSlope * supply
end LeanVerify
