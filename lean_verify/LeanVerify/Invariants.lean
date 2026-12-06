import LeanVerify.Transitions
namespace LeanVerify
def walter_brattain_aiCurvePrice (supply : Nat) : Nat :=
  walter_brattain_aiInitialPrice + walter_brattain_aiSlope * supply
end LeanVerify
