import LeanVerify.Correctness
namespace LeanVerify
def walter_brattain_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (walter_brattain_aiDisburse walter_brattain_aiInitReserve 7 200).isSome = true := by decide
example : walter_brattain_aiDisburse walter_brattain_aiInitReserve 9 200 = none := by decide
example : walter_brattain_aiDisburse walter_brattain_aiInitReserve 7 600 = none := by decide
end LeanVerify
