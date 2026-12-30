import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace FourFrontiers

theorem middleWeight (k i j : ℝ) :
    2*(k-3+3*i+j)+2*(k-1+j-i-2)-4*(k-3) = 4*(i+j) := by ring

theorem volumeTerm (k i j : ℝ) :
    (k-1+j-i)*(k-2+j-i)/2 =
    (k-1)*(k-2)/2+k*(j-i)+((j-i)^2-3*(j-i))/2 := by ring

theorem rowL (B i : ℝ) : B-i-1+4*i=B-1+3*i := by ring
theorem rowG (B i : ℝ) : B+i-1+2*i=B-1+3*i := by ring

theorem holeCharge (k t M : ℝ) :
    -2*(3*k)*t+2*M+4*k*t = -2*k*t+2*M := by ring

theorem addCharge (k a b M P : ℝ) :
    2*k*a+2*M+2*k*b+2*P-4*k*(a+b) = -2*k*(a+b)+2*M+2*P := by ring

theorem twoSquares (x y z : ℝ) (hz : 0 < z) (hxy : y ≤ x) :
    x^2+y^2 < (x+z)^2+(y-z)^2 := by
  nlinarith [mul_pos hz hz,mul_le_mul_of_nonneg_right hxy hz.le]

theorem limitingPrice (x y : ℝ) (hx : 0 ≤ x) (hy : 0 ≤ y)
    (h : 4*(x+y) ≤ 2*|y-x|) : x=0 ∧ y=0 := by
  rcases le_total x y with g | g
  · rw [abs_of_nonneg (sub_nonneg.mpr g)] at h
    constructor <;> linarith
  · rw [abs_of_nonpos (sub_nonpos.mpr g)] at h
    constructor <;> linarith

theorem localWeight (m B i a j : ℝ) :
    (m+i+2*a+j)+(m+B-1+i+a+2*j)-(2*m+B-1)=2*i+3*a+3*j := by ring

theorem segment (t m B c : ℝ) :
    2*t*(m+c)+t*(t-1)-(2*m+B-1)*t = -B*t+t^2+2*t*c := by ring

theorem negativeSegment (t m B g : ℝ) :
    -2*t*(m+B-1+g)+t*(t-1)+(2*m+B-1)*t = -B*t+t^2-2*t*g := by ring

theorem localSlope (B c h v : ℝ) (hv : 0 ≤ v) (hc : -h ≤ c) :
    -B-2*h ≤ -B+2*v+2*c := by linarith

theorem localDifference (B c v u : ℝ) :
    (-B*v+v^2+2*v*c)-(-B*u+u^2+2*u*c)=(v-u)*(-B+u+v+2*c) := by ring

theorem localBound (B c h v u : ℝ)
    (hvu : u ≤ v) (hu : 0 ≤ u) (hc : -h ≤ c) :
    -(B+2*h)*(v-u) ≤ (-B*v+v^2+2*v*c)-(-B*u+u^2+2*u*c) := by
  rw [localDifference]
  rw [mul_comm (v-u)]
  apply mul_le_mul_of_nonneg_right _ (sub_nonneg.mpr hvu)
  linarith

theorem pairGap (W h A R Q : ℝ) (hr : (W-1)*h ≤ R)
    (hq : 2*Q = W*(W-1)+h*(W-1)-A) :
    (W-1)*(h-W)/2+A/2 ≤ R-Q := by linarith

theorem splitGap (W h T : ℝ) :
    (W-1)*(h-W)/2+h*(W-T)/2 =
    (W-1)*(h-T)/2+(h-W+1)*(W-T)/2 := by ring

theorem overlapGap (W h T : ℝ) (hw : W ≤ h) (ht : T ≤ W) :
    (W-1)*(h-T)/2 ≤ (W-1)*(h-W)/2+h*(W-T)/2 := by
  rw [splitGap]
  have e : 0 ≤ h-W+1 := by linarith
  linarith [mul_nonneg e (sub_nonneg.mpr ht)]

theorem longest (L h : ℝ) :
    (L-1)*(h-L)-(h-L)*(h-L+1)/2=(h-L)*(3*L-h-3)/2 := by ring

theorem lineGain (R P Q : ℝ) :
    3*R-min (R+2*P) (R+2*Q)=2*(R-min P Q) := by
  rcases le_total P Q with h | h
  · rw [min_eq_left h,min_eq_left (show R+2*P ≤ R+2*Q by linarith)]
    ring
  · rw [min_eq_right h,min_eq_right (show R+2*Q ≤ R+2*P by linarith)]
    ring

end FourFrontiers

#print axioms FourFrontiers.middleWeight
#print axioms FourFrontiers.volumeTerm
#print axioms FourFrontiers.rowL
#print axioms FourFrontiers.rowG
#print axioms FourFrontiers.holeCharge
#print axioms FourFrontiers.addCharge
#print axioms FourFrontiers.twoSquares
#print axioms FourFrontiers.limitingPrice
#print axioms FourFrontiers.localWeight
#print axioms FourFrontiers.segment
#print axioms FourFrontiers.negativeSegment
#print axioms FourFrontiers.localSlope
#print axioms FourFrontiers.localDifference
#print axioms FourFrontiers.localBound
#print axioms FourFrontiers.pairGap
#print axioms FourFrontiers.splitGap
#print axioms FourFrontiers.overlapGap
#print axioms FourFrontiers.longest
#print axioms FourFrontiers.lineGain
