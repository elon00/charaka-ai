import LeanVerify.Transitions
namespace LeanVerify
def charaka_aiCurvePrice (supply : Nat) : Nat :=
  charaka_aiInitialPrice + charaka_aiSlope * supply
end LeanVerify
