import LeanVerify.Correctness
namespace LeanVerify
def charaka_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (charaka_aiDisburse charaka_aiInitReserve 7 200).isSome = true := by decide
example : charaka_aiDisburse charaka_aiInitReserve 9 200 = none := by decide
example : charaka_aiDisburse charaka_aiInitReserve 7 600 = none := by decide
end LeanVerify
