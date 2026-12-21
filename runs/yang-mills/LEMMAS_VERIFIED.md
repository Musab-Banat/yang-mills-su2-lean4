# سجل الليّمات الموثَّقة والمعاد تدويرها (`runs/yang-mills/LEMMAS_VERIFIED.md`)

**بوابة الصدق (حرفيًا):** **«لم أثبت المسألة»** — جميع الليّمات أدناه نتائج جبرية أو توافقية أو شبكية مساعدة عند تباعد شبكي ثابت $a = 1$، ولا تثبت مسألة وجود يانغ–ميلز الكمومية وفجوة الكتلة في $\mathbb{R}^4$.

---

## أولًا: ليّمات Lean 4.36.0 النظيفة (خالٍ من `sorry`/`admit`/`native_decide`/`bv_decide`)

| الاسم | التوقيع الرياضي | الملف | حالة CI | الاعتماديات |
| :--- | :--- | :--- | :--- | :--- |
| `sqInt_nonneg` | `∀ z : Int, 0 ≤ z * z` | `lean/YangMillsTargets.lean` | **`GREEN`** (`CI #2`, `6074fda`) | `{propext, Classical.choice, Quot.sound}` فقط |
| `weightedSumSq_nonneg` | `∀ xs : List (Int × Int), (∀ p ∈ xs, 0 ≤ p.1) → 0 ≤ weightedSumSq xs` | `lean/YangMillsTargets.lean` | **`GREEN`** (`CI #2`, `6074fda`) | `sqInt_nonneg` |
| `kp_domination_step` | `∀ S A M : Int, S ≤ A → 0 ≤ M → M * S ≤ M * A` | `lean/YangMillsTargets.lean` | **`GREEN`** (`CI #2`, `6074fda`) | `{propext, Classical.choice, Quot.sound}` فقط |
| `n5_forces_E_eq_10` | `∀ E : Nat, 2 * E ≤ 4 * 5 → 4 * 5 - 10 ≤ E → E = 10` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `omega` فقط |
| `n6_cube_equilibrium` | `4 * 6 = 2 * 12 ∧ 4 * 6 - 15 ≤ 12` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `decide` فقط |
| `fp_budget_beats_kp_order2` | `∀ p q : Int, 0 < p → 2 * p * q < 2 * p * q + p * p` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `Int.mul_pos`, `omega` |
| `su3_to_su2_unified_d2_ratio_3_to_2` | `2 * 3 * 3 * 2 = 3 * (2 * 2 * 3)` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `decide` فقط *(مُصحَّح بعد الخطأ #10)* |
| `sun_fund_and_adj_dims` | `∀ N : Nat, 2 ≤ N → N * N - 1 + 1 = N * N` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `Nat.mul_le_mul`, `Nat.sub_add_cancel` |
| `sun_leading_coeff_exceeds_su2_d2` | `∀ N : Nat, 3 ≤ N → 2 < N` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `omega` فقط *(مُصحَّح بعد الخطأ #10)* |
| `z4_plaquette_degree_and_nmin` | `(20 + 1 : Nat) = 21 ∧ 21 < 4 * 6` | `lean/YangMillsRound11Bounds.lean` | **`GREEN`** (`CI #4`, `7687059`) | `decide` فقط |

## ثانيًا: ليّمات عددية/تحليلية مصدّقة ببايثون (جاهزة للتدوير إلى Lean/Mathlib)
- **إيجابية الانعكاس غير الدائرية (`verify_ym_targets_r2.py`):** مصفوفة غرام $4\times 4$ كثيفة على أساس غير متعامد عند $\beta=2.3$: $\lambda_{\min} = 0.016176 > 0$.
- **إغلاق $n=5 \implies n_{\min}=6$ في $\mathbb{Z}^4$ (`verify_ym_targets_r4.py`):** `25/25` زوج بلاكيتات على رابطين متقابلين متوازيين تتشارك `0` روابط.
- **حد عدّ الأشجار غير المقارب (`verify_ym_targets_r5.py`):** $c_K = \frac{(K-1)^{K-1}}{(K-2)^{K-2}} = 50.2821 < eK = 54.3656$ ($K=20$).
- **عتبة Fernández–Procacci المحسَّنة لـ $SU(2)$ (`verify_ym_targets_r7.py`، $a=1$):** $\alpha_{\mathrm{opt}} = 0.142442$، $\beta_{\mathrm{FP}}^{\mathrm{opt}} = 0.010396$.
- **تلاشي الارتباط المتصل المنتظم في الحجم (`verify_ym_targets_r8.py`، $a=1$):** $|C_{\Lambda,\beta}(t)| \le (e^\alpha-1)e^{-2\mu}e^{-4\mu t}$ ($4\mu = 5.7123$ عند $\beta=0.0025$).
- **الرباعي المتصل لـ $SU(2)$ عند $a=1$ (`verify_ym_targets_r7.py`):** $\kappa_4(0) = -1/16$ (خطأ `0.0`).
- **حدّ $\rho_{SU(3)}$ المغلق (`verify_ym_targets_r10.py`):** $\rho_{SU(3)}(\beta) \le \frac{1}{8}(e^\beta(\beta^3+9\beta^2+19\beta+8)-8) - \frac{3}{8}\beta$.

## ثالثًا: العوائق والمحاولات المرفوضة (كي لا تُكرَّر)
1. **❌ تمثيل لابلاس الخالص على توروس دوري منتهٍ (خطأ R1 #1):** يجب تضمين الحدود العائدة $e^{-E(L-t)}$ أو أخذ $L_t \to \infty$ أولًا.
2. **❌ اختبار غرام القطري لـ OS RP (خطأ R1 #5):** دائري وتافه؛ يُستبدل دائمًا بأساس غير متعامد أو اختبار متعدد الروابط غير فئوي.
3. **❌ استخدام $d(\gamma)=0$ كدليل على فجوة الكتلة (خطأ R1 #3):** يثبت تقارب $\ln Z$ فقط لا التناقص الأسي.
4. **❌ بتر متسلسلة `rho_su2` بلا حد ذيل تحليلي (خطأ R1 #4):** غير مصدّق رياضيًا.
5. **❌ استخدام النسبة `3 : 1` بين $SU(3)$ و$SU(2)$ في R10–R11 (خطأ #10):** ناتج عن خلط تعريف $\sum d_r(c_r/c_0)$ ($SU(2) \to 1\beta$) مع $\sum d_r^2(c_r/c_0)$ ($SU(3) \to 3\beta$)؛ النسبتان الموحّدتان الصحيحتان هما **`1 : 1`** (لتعريف $d_r$) و**`3 : 2`** (لتعريف $d_r^2$).
6. **❌ الاعتماد على التقدير المقارب `29.24` كحد سفلي صارم (خطأ R1 #3):** استُبدل بحدود FP المصدّقة مع $d(\gamma)=\mu|\gamma|$.
7. **❌ مونت كارلو $SU(3)$ بلا متغير ضبط عند $\beta=0.06$ (خطأ R9 #9):** ضجيج `SE=0.0035` يطغى على الإشارة؛ يُستخدم دائمًا طرح `w - 1`.


### إضافات R12–R13
- **`YangMillsUnifiedNorm.lean` (5 ليّمات):** **`GREEN`** (`CI #4`, `7687059`, بعد إصلاح `Nat.mul_left_comm 2 N N` استباقيًا على الفرع؛ `self_caught_error #11`).
- **`YangMillsStringTension.lean` (4 ليّمات — **`GREEN` (`CI #5`, `3bf8e9e`)**):** `su2_rf_denominator`, `su3_rf_denominator`, `sun_denom_gt_su2_denom`, `wilson_area_pos`.
- **نتائج Python R13 (`verify_ym_targets_r13.py`):** شدّ الوتر المصدّق عند $a=1$ موجب صارمًا لكل من $SU(2)$ و$SU(3)$ داخل نطاق FP، وتحديد فرق المعامل الزائف الحقيقي في `arXiv:2605.02156v1` ($r_F^{SU(2)} = \beta/4$ لا $\beta/8$، و$r_F^{SU(3)} = \beta/18$).


### إضافات R14
- **`YangMillsCreutzRatio.lean` (3 ليّمات جديدة — `UNCOMPILED_PENDING_CI`):** `creutz_perimeter_cancels`, `creutz_area_extracts_one`, `creutz_four_area_sum` (قوانين الإلغاء الدقيقة لقانون المحيط واستخلاص المساحة في نسبة كروتس).
- **نتائج Python R14 (`verify_ym_targets_r14.py`):** تحقق إلغاء قانون المحيط إلى دقة الآلة (`< 1e-13`)، وحدود سفلية صارمة موجبة لنسبة كروتس $\chi(R,T) > 0$ لـ $SU(2)$ و$SU(3)$ حتى حلقات $6\times 6$ عند $\beta \in \{0.0010, 0.0025\}$ ($a=1$)، مع توثيق تحذير $U(1)$ رباعي الأبعاد (`Frohlich-Spencer 1982`).
