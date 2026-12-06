import ArithmeticLeaf
set_option autoImplicit false
namespace Lemniscate22
abbrev CertLeaf := Bounds × Fin 4
def baseUp : ℚ := (2267949192431123/2000000000000000)
def gainUp : ℚ := (972955074527657/1000000000000000)
def rationalOk (_ : Rectangle) (d : CertLeaf) : Bool := checkArithmetic baseUp gainUp d.1 d.2
end Lemniscate22
