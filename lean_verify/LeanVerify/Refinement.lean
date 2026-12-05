import LeanVerify.Correctness
namespace LeanVerify
def andrei_sakharov_aiInitReserve : ReserveState :=
  { initialized := true, authority := 7, totalSupply := 0, reserveLamports := 500 }
example : (andrei_sakharov_aiDisburse andrei_sakharov_aiInitReserve 7 200).isSome = true := by decide
example : andrei_sakharov_aiDisburse andrei_sakharov_aiInitReserve 9 200 = none := by decide
example : andrei_sakharov_aiDisburse andrei_sakharov_aiInitReserve 7 600 = none := by decide
end LeanVerify
