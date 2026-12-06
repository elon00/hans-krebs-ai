import LeanVerify.Transitions
namespace LeanVerify
def hans_krebs_aiCurvePrice (supply : Nat) : Nat :=
  hans_krebs_aiInitialPrice + hans_krebs_aiSlope * supply
end LeanVerify
