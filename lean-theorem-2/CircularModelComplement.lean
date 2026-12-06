import CircularModelMajorArc
import DidoChordSeam

namespace Lemniscate22
open Set Complex MeasureTheory Metric
open scoped ENNReal
noncomputable section

def leftDiskCap (R d : ℝ) : Set ℂ := closedBall 0 R ∩ {z : ℂ | z.re ≤ d}

def verticalChordOpen (d c : ℝ) : Set ℂ := {z | z.re = d ∧ z.im ∈ Ioo (-c) c}

theorem isCompact_leftDiskCap (R d : ℝ) : IsCompact (leftDiskCap R d) :=
  (isCompact_closedBall _ _).inter_right (isClosed_le Complex.continuous_re continuous_const)

theorem leftDiskCap_frontier_off_chord {R b : ℝ} (hR : 0<R)
    (hb : b ∈ Ioc 0 (Real.pi/2)) :
    frontier (leftDiskCap R (R*Real.cos b)) \ verticalChordOpen (R*Real.cos b) (R*Real.sin b)
      ⊆ {z : ℂ | ‖z‖ = R ∧ z.re ≤ R*Real.cos b} := by
  let d := R*Real.cos b
  let c := R*Real.sin b
  let K := leftDiskCap R d
  intro z hz
  have hzK : z ∈ K := (isCompact_leftDiskCap R d).isClosed.frontier_subset hz.1
  have hzNorm : ‖z‖ ≤ R := mem_closedBall_zero_iff.mp hzK.1
  have hzRe : z.re ≤ d := hzK.2
  refine ⟨le_antisymm hzNorm ?_,hzRe⟩
  by_contra! hy
  have hor : z.re = d := by
    by_contra hn
    have hz' : z.re < d := lt_of_le_of_ne hzRe hn
    have H : IsOpen (ball (0:ℂ) R ∩ {w : ℂ | w.re < d}) :=
      isOpen_ball.inter (isOpen_lt continuous_re continuous_const)
    have Hsub : ball (0:ℂ) R ∩ {w : ℂ | w.re < d} ⊆ K :=
      fun w hw => ⟨ball_subset_closedBall hw.1, (show w.re < d from hw.2).le⟩
    exact hz.1.2 (interior_maximal Hsub H ⟨mem_ball_zero_iff.mpr hy,hz'⟩)
  have Hsq := (sq_lt_sq₀ (norm_nonneg _) hR.le).mpr hy
  have Ide : z.re^2+z.im^2 = ‖z‖^2 := by
    rw [← Complex.normSq_eq_norm_sq,Complex.normSq_apply]
    ring
  rw [← Ide,hor] at Hsq
  have hv : d^2+c^2 = R^2 := by
    dsimp [d,c]
    linear_combination R^2 * Real.sin_sq_add_cos_sq b
  have hcp : 0<c := mul_pos hR (Real.sin_pos_of_pos_of_lt_pi hb.1
    (hb.2.trans_lt (by linarith [Real.pi_pos])))
  have ho : |z.im| < c := (sq_lt_sq₀ (abs_nonneg _) hcp.le).mp (by
    rw [sq_abs]
    linarith)
  exact hz.2 ⟨hor,abs_lt.mp ho⟩

theorem leftDiskCap_outer_length_le {R b : ℝ} (hR : 0<R) (hb : b ∈ Ioc 0 (Real.pi/2)) :
    Measure.hausdorffMeasure 1
      (frontier (leftDiskCap R (R*Real.cos b)) \ verticalChordOpen (R*Real.cos b) (R*Real.sin b)) ≤
      ENNReal.ofReal (2*R*(Real.pi-b)) :=
  (measure_mono (leftDiskCap_frontier_off_chord hR hb)).trans (leftCircularPart_length_le hR hb)

end
end Lemniscate22
#print axioms Lemniscate22.leftDiskCap_outer_length_le
