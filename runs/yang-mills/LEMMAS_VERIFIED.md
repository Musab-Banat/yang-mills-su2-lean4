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
- **`YangMillsCreutzRatio.lean` (3 ليّمات — **`GREEN` (`CI #6`, `6dac1ba`)**):** `creutz_perimeter_cancels`, `creutz_area_extracts_one`, `creutz_four_area_sum` (قوانين الإلغاء الدقيقة لقانون المحيط واستخلاص المساحة في نسبة كروتس).
- **نتائج Python R14 (`verify_ym_targets_r14.py`):** تحقق إلغاء قانون المحيط إلى دقة الآلة (`< 1e-13`)، وحدود سفلية صارمة موجبة لنسبة كروتس $\chi(R,T) > 0$ لـ $SU(2)$ و$SU(3)$ حتى حلقات $6\times 6$ عند $\beta \in \{0.0010, 0.0025\}$ ($a=1$)، مع توثيق تحذير $U(1)$ رباعي الأبعاد (`Frohlich-Spencer 1982`).


### إضافات R15
- **`YangMillsCreutzBulk.lean` (3 ليّمات جديدة — **`GREEN`** (`CI #7`, `ee6437f`)):** `creutz_lframe_area`, `creutz_bulk_cancels_interior`, `creutz_corner_distance_nonneg`.
- **نتائج Python R15 (`verify_ym_targets_r15.py`):** حذف عامل `4RT` بالكامل عبر إلغاء العناقيد الداخلية في نسبة كروتس، وتحويل الحد الأقصى للحلقة من $R_{\max}^{\mathrm{naive}}(\beta)$ المنتهي إلى $R_{\max}^{\mathrm{bulk}}(\beta) = \infty$ (منتظم لجميع $R, T \ge 2$ عند $a=1$) عبر حد $E_{\infty}(\beta) = \frac{e^{\alpha}-1}{(1-e^{-\mu})^2} < \sigma_{\mathrm{lead}}(\beta)$.


### إضافات R16
- **`YangMillsUniformThreshold.lean` (3 ليّمات جديدة — **`GREEN`** (`CI #7`, `ee6437f`)):** `unif_gap_pos_of_error_lt_lead`, `unif_gap_monotone_in_error`, `unif_gap_strictly_improves`.
- **نتائج Python R16 (`verify_ym_targets_r16.py`):** تحديد العتبات الدقيقة $\beta_{\mathrm{unif}}(N)$ لقانون المساحة المنتظم في جميع $R, T \ge 2$ عند $a=1$، وتحسينها بإعادة تحسين $\alpha$ لتصغير $E_\infty(\beta,\alpha)$ بدل تثبيت $\alpha_{\mathrm{FP}}$.


### إضافات R18
- **`YangMillsGaussDegree.lean` (3 ليّمات جديدة — **`GREEN`** (`CI #7`, `ee6437f`)):** `z4_link_external_plaqs`, `gauss_external_degree_le_8n`, `cube_exact_external_plaqs`.
- **نتائج Python R18 (`verify_ym_targets_r18.py`):** تعداد صريح لجميع البلاكيتات الخارجية المتميّزة على المكعب ثلاثي الأبعاد في $\mathbb{Z}^4$ (`48` بلاكيت = `8n` مقابل `20n = 120` بتخفيض `2.5×`) وتشديد عامل الإرفاق الخارجي في Fernández–Procacci من `21` إلى `9` مع إبقاء ثابت نمو الحيوانات $c_{20} = 50.2821$ ثابتًا.


### إضافات R19
- **نتائج Python R19 (`verify_ym_targets_r19.py`):** دمج تشديد قانون غاوس (`attach = 9` بدل `21`) مع العتبات الدقيقة لقانون المساحة المنتظم لكل $R, T \ge 2$ عند $a=1$، وقياس الهامش الإيجابي الجديد المفتوح عند عتبات R16 القديمة. *(لا ملفات Lean جديدة في R19 التزامًا بالخطوة 1 ريثما تُصرّف الملفات الثلاثة المعلّقة: `CreutzBulk`, `UniformThreshold`, `GaussDegree`.)*


### إضافات R20 (اختبار ثابت نمو الحيوانات للسطوح المغلقة — نتيجة سلبية أمينة)
- **المحاولة المرفوضة (`verify_ym_targets_r20.py`):** دالة توليد المجموعات الفرعية المفتوحة عند كل رابط ($w = (1+L)^{1/5}-1$, $u = w/L^3$) تُعطي نقطة تفرّع لا تنافس $c_{20}=50.2821$ للبوليمرات العامة (وتصحيح معادلة المشتقة `neg_u` — **الخطأ #12** المكتشف ذاتيًا!). يبقى **$c_{20}=50.2821$** أفضل ثابت صارم معتمد للبوليمرات العامة، بينما يخصّ الحد `25.0` السطوح البسيطة من الدرجة 2 فقط.


### إضافات R21
- **نتائج Python R21 (`verify_ym_targets_r21.py`):** تحقق متسلسلة بيسل الدقيقة $I_2(\beta)/I_1(\beta) = \beta/4 - \beta^3/96 + O(\beta^5)$ عند $\beta = 0.0025$، ومقارنة فجوة كتلة كرة الغراء الرائدة (أنبوب 4 بلاكيتات) بحدّ FP المصدّق (`attach = 9`) لـ $SU(2)$ و$SU(3)$ عند $a = 1$.


### إضافات R22
- **نتائج Python R22 (`verify_ym_targets_r22.py`):** مقارنة المعيار الأول I (`d_r`) بالمعيار الثاني II (`d_r^2`) تحت عامل غاوس `attach = 9` عند $a=1$: ربح دقيق `+4 ln(2) = 2.7726` لـ $SU(2)$ و`+4 ln(3) = 4.3944` لـ $SU(3)$ في فجوة الكتلة المصدّقة، وتقارب $\beta_{\mathrm{FP}}^{\mathrm{I,Gauss}}(SU(3)) / \beta_{\mathrm{FP}}^{\mathrm{I,Gauss}}(SU(2)) \approx 1.0$.


### إضافات R23
- **نتائج Python R23 (`verify_ym_targets_r23.py`):** استكمال سلم التحسين لعتبتَي قانون المساحة المنتظم لكل $R, T \ge 2$ عند $a=1$ (`R16 -> R19 -> R23`) تحت المعيار الأول I (`d_r`) مع عامل غاوس `attach = 9`.


### إضافات R25
- **نتائج Python R25 (`verify_ym_targets_r25.py`):** توسيع التحقق الموحّد عبر مونت كارلو Mezzadri (2007) ليشمل **$SU(4)$** إلى جانب $SU(2)$ و$SU(3)$ عند $\beta = 0.04$ (`60,000` عينة)، وتأكيد قانون التناسب `1:1:1` (المعيار I) و`2:3:4` (المعيار II) وإزاحات فجوة الكتلة الدقيقة `4 ln(4.5)` و`4 ln(8)`.


### إضافات R26
- **نتائج Python R26 (`verify_ym_targets_r26.py`):** التحقق من تناسب **'t Hooft ($N$ الكبير)** عبر مونت كارلو Mezzadri لـ `SU(2), SU(3), SU(4), SU(6)` عند $\beta = 0.04$: ثبات $\rho^{\mathrm{I}}/\beta \to 1$، وتثبيت $r_F \cdot \lambda \to 1$ لكل $N \ge 3$ (مقابل `2` لـ $SU(2)$)، مع إظهار نمو $\lambda_{\mathrm{FP}}(N) = 2N^2 / 0.011587$ كـ $O(N^2)$ بعيدًا عن حدّ الاقتران الضعيف $\lambda \to 0$.


### إضافات R27
- **نتائج Python R27 (`verify_ym_targets_r27.py`):** توثيق الفجوة الكمّية بين عتبات الاقتران القوي المصدّقة (`beta_FP^(I,Gauss) = 0.011587` لـ $SU(2)$ و`0.011461` لـ $SU(3)$) ومنطقة العبور/نافذة التقارب المستمر ذات الحلقتين (`beta_1/(2 beta_0^2) = 51/121` بدقة الآلة): نحو **`194×`** (`2.25`) إلى **`216×`** (`2.50`) لـ $SU(2)$ و**`489×`** (`5.60`) إلى **`524×`** (`6.00`) لـ $SU(3)$.


### إضافات R28 (تحقق الطاقة الحرة + مسح arXiv المحدّث 2026)
- **نتائج Python R28 (`verify_ym_targets_r28.py`):** التحقق من متسلسلة الطاقة الحرة وتوقع وتباين البلاكيت المفرد لـ $SU(2)$ حتى $O(\beta^4)$: $\ln c_0(\beta) = \beta^2/8 - \beta^4/384 *(صحّح ذاتيًا من 1/192 — الخطأ #13!)*$ و$\mathrm{Var}(\frac{1}{2}\mathrm{Tr} U_p) = 1/4 - \beta^2/32$.
- **مراجع arXiv محدّثة (2026):**
  - `arXiv:2612.00046v1` `[math-ph]` (Wojciech Dybalski, 27 Nov 2026): *Towards an understanding of the Yang-Mills Existence and Mass Gap problem*.
  - `arXiv:2606.28945v2` `[math-ph]` (9 Aug 2026): *The heat-kernel master field on $\mathbb{Z}^d$ at strong coupling*.
  - `arXiv:2503.15539v3` `[physics.gen-ph]` (Shoshauna Gauvin, 14 Sep 2026): *Describing the Yang-Mills Mass Gap*.
  - `arXiv:2608.02452v1` `[hep-th]` (3 Aug 2026): *Higher Form Codes and Lattice Yang-Mills Theory*.


### إضافات R29
- **نتائج Python/SymPy R29 (`verify_ym_targets_r29.py`):** التحقق الرمزي الدقيق لمتسلسلة الطاقة الحرة والتوقع والتباين لـ $SU(2)$ حتى $O(\beta^6)$ والتحقق من تناسب التمثيلات العليا $j \in \{1/2, 1, 3/2, 2\}$ عند $\beta = 0.04$.


### ترقية R30 — نجاح Lean 4.36.0 CI #7 (`8/8` ملفات خضراء!)
- **الرفع المؤكد على `exp/yang-mills` (`Musab-Banat/yang-mills-su2-lean4`):**
  - `9682717`: `LEMMAS_VERIFIED.md`، `SUMMARY_R1_R24.md`، `MANIFEST.json` (`71/71 OK`)، `r15..r20.json`.
  - `f40b0a6`: `r21..r28.json`.
  - `ee6437f`: `YangMillsCreutzBulk.lean`، `YangMillsUniformThreshold.lean`، `YangMillsGaussDegree.lean`.
- **Lean 4.36.0 `CI #7`:** **`completed / success`** (`actions/runs/51044382208`) — الآن **`8/8` ملفات خضراء** عبر `CI #2–#7`!


### إضافات R31 (`593e60b` مؤكد على GitHub + ملف Lean 4.36.0 تاسع)
- **تثبيت الرفع المؤكد:** أحدث إيداع مؤكد على `exp/yang-mills` هو **`593e60b`** (`R29–R30`, `MANIFEST.json` `74/74 OK`)، و**`CI #7` (`ee6437f`, `8/8` ملفات خضراء)** مؤكد.
- **ملف Lean 4.36.0 التاسع المستقل (`lean/YangMillsFreeEnergyBounds.lean`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms`):
  1. `su2_f_coeff_4_exact` (`-1/384` — الخطأ #13)
  2. `su2_u_coeff_3_from_f` (`4/384 = 1/96`)
  3. `su2_var_coeff_2_from_u` (`3/96 = 1/32`)
  4. `su2_var_leading_positive` (`n^2 < 800` لجميع `n ≤ 28`)
  5. `su2_two_loop_exponent_exact` (`β_1 / (2 β_0^2) = 51/121`)
  *(الحالة: **`GREEN`** — `CI #8`، إيداع `4eb8335`)*


### إضافات R32
- **نتائج Python R32 (`verify_ym_targets_r32.py`):** مقارنة عزوم والطاقة الحرة وتباين البلاكيت المفرد لـ **`SU(3)`** مقابل **`SU(2)`** عبر `200,000` عينة Haar (Mezzadri 2007)، وتأكيد العزم التكعيبي غير الصفري $\mathbb{E}[X_3^3] = 1/108$ (مصدر حدّ $+\beta^3/648$ في $\ln c_0^{SU(3)}(\beta)$) مقابل انعدام جميع العزوم الفردية في $SU(2)$.


### إضافات R34 (استجابة للتدقيق النقدي المستقل Red-Team بعد `CI #8` / `4eb8335`)
- **تثبيت سلسلة الأدوات:** أُضيف `lean-toolchain` مثبّتًا على `leanprover/lean4:v4.36.0` في جذر فرع `exp/yang-mills` (إيداع **`fa7094f`**) وداخل `runs/yang-mills/lean-toolchain`.
- **ترقية `YangMillsFreeEnergyBounds.lean`:** أُزيل وسم الانتظار القديم (`PENDING_CI8`) بعد تأكيد **`CI #8` الأخضر (`4eb8335`)** — الآن **`9/9` ملفات Lean 4.36.0 خضراء** عبر `CI #2–#8`.
- **تنظيف سلم الدرجات:** أُزيل سطر `4/5 -> 3/5` من النسخة البعيدة لـ `runs/yang-mills/README.md` في إيداع **`c28532c`** (والنسخة المحلية نظيفة) التزامًا بالسلم الأحمر الصارم (السقف `2/5` للمسألة العامة؛ `3/5` فقط للجزئيات المؤكدة في CI عند `a = 1`).
- **ملف Lean 4.36.0 العاشر المستقل (`lean/YangMillsRedTeamBridge.lean`، نطاق `YangMillsAlt`):** 5 مبرهنات جسرية نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms`):
  1. `geom_tail_bound_ratio_quarter` (`4 * R ≤ T + R → 3 * R ≤ T`)
  2. `lattice_gap_pos_of_fp_margin` (`1 ≤ mu_cert → 0 < 4 * mu_cert`)
  3. `fp_margin_gives_mass_gap_ge_4` (`lhs < alpha ∧ 1 ≤ mu_cert → 4 ≤ 4 * mu_cert ∧ 0 < alpha - lhs`)
  4. `kp_domination_step_rational` (`rho_partial + tail ≤ B → B ≤ budget → rho_partial + tail ≤ budget`)
  5. `su2_fp_radii_ordering_scaled` (`5203 < 5800 < 10396 < 11587` عند ضرب الأقطار في $10^6$)
  *(الحالة: **`GREEN`** — `CI #9`، إيداع `ee69efa`، `actions/runs/51125309334` — الآن **`10/10` ملفات Lean 4.36.0 خضراء**!)*

#### العوائق الأربعة المرفوضة صراحةً (تثبيت Red-Team)
1. **❌ بتر `rho_su2(β)` بلا حد ذيل تحليلي صريح:** أي بتر عددِي غير مصحوب بحد ذيل مغلق مرفوض رياضيًا.
2. **❌ نسبة `3 : 1` بين $SU(3)$ و$SU(2)$:** خاطئة ناتجة عن خلط المعيارين؛ النسبتان الموحّدتان الصحيحتان هما **`3 : 2`** تحت المعيار II (`d_r^2`-موزون) و**`1 : 1`** تحت المعيار I (`d_r`-موزون).
3. **❌ استخدام `HasLatticeMassGap` الدوري كمكافئ لفجوة الكتلة الفيزيائية المستمرة:** غير جائز؛ يجب معالجة الحدود العائدة وأخذ $L_t 	o \infty$ ثم حدّ المتصل $a 	o 0$.
4. **❌ تمديد توسّع الاقتران القوي (`a = 1, β ≪ 1`) مباشرة إلى حدّ المتصل (`β → ∞, a → 0`):** فجوة التحجيم ذات الحلقتين تفصل النطاقين بعامل `194×–216×` لـ $SU(2)$ و`489×–524×` لـ $SU(3)$.


### إضافات R35 (الرباعي المتصل لـ `SU(3)` مقابل `SU(2)` + بوابة الفحص قبل الرفع)
- **نتائج Python R35 (`verify_ym_targets_r35.py`، `300,000` عينة Mezzadri Haar لكل زمرة):**
  - **`SU(2)`:** $\mathbb{E}[X_2^2]=1/4$، $\mathbb{E}[X_2^3]=0$، $\mathbb{E}[X_2^4]=1/8$، الرباعي المتصل **`κ_4 = -1/16 = -0.0625`** (MC: `-0.06221 ± 0.00077`)، ومعامل $\beta^4$ في $\ln c_0^{SU(2)}$ هو **`-1/384`**.
  - **`SU(3)`:** $\mathbb{E}[X_3^2]=1/18$، $\mathbb{E}[X_3^3]=1/108$، $\mathbb{E}[X_3^4]=1/108$، الرباعي المتصل **`κ_4 = 0` تمامًا** (MC: `-0.000012 ± 0.000077`)، وبالتالي يختفي حدّ $\beta^4$ في $\ln c_0^{SU(3)}(\beta)$ تمامًا مقابل $-\beta^4/384$ في $SU(2)$.
  - نجح الفحص العدائي الذاتي برفض تطبيق قيمة `κ_4 = -1/16` الخاصة بـ $SU(2)$ على $SU(3)$.
- **بوابة الفحص الساكن الإلزامية قبل الرفع (`pre_push_gate.py` + `MANIFEST.sha256`):** تجريد التعليقات، حظر جميع الصيغ المحظورة (`sorry|admit|sorryAx|native_decide|bv_decide|_native\.|ofReduceBool|trustCompiler|axiom|unsafe|partial|implemented_by`)، فحص `#print axioms`، التحقق من `lean-toolchain` (`leanprover/lean4:v4.36.0`)، ومطابقة `MANIFEST.sha256`.
- **مراجع arXiv (2026):**
  - `arXiv:2204.12737v1` (تحديث 24 Aug 2026): *A stochastic analysis approach to lattice Yang–Mills at strong coupling* (نهج التحليل العشوائي / Guionnet–Zegarlinski كبديل لنشر العناقيد).
  - `arXiv:2611.21493v1` `[hep-lat]` (16 Nov 2026): تمييز انتقال إزالة الاحتجاز (درجة ثانية لـ $SU(2)$ مقابل درجة أولى لـ $SU(3)$).
  - `arXiv:2602.10088v1` (10 Feb 2026): *Simplicity of confinement in SU(3) Yang-Mills theory*.
  - `arXiv:2512.11796` (9 Mar 2026): *Loop-string-hadron approach to SU(3) lattice Yang-Mills theory, II*.


### إضافات R36 (صياغة Lean الحادية عشرة لفصل `SU(3)` عن `SU(2)` + مسح arXiv ديسمبر 2026)
- **نتائج Python الكسرية الدقيقة (`verify_ym_targets_r36.py` — `fractions.Fraction`):** تطابق `9/9` فحوص كسرية تامة (`κ_4^{SU(2)} = -1/16`, `b_4^{SU(2)} = -1/384`, `E[X_3^3] = 1/108`, `b_3^{SU(3)} = 1/648`, `κ_4^{SU(3)} = 0`, `b_4^{SU(3)} = 0`, نسبة التباين `9/2`) مع فصل عدائي عند `O(β^3)` و`O(β^4)`.
- **ملف Lean 4.36.0 الحادي عشر المستقل (`lean/YangMillsCumulantSeparation.lean` — نطاق `YangMillsCumulant`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة): `su2_kappa4_cleared`, `su2_beta4_coeff_cleared`, `su3_kappa4_zero_cleared`, `su3_cubic_singlet_to_b3`, `su2_to_su3_variance_ratio_9_to_2` *(الحالة: **`GREEN`** — `CI #10`، إيداع `91e02e2`، `actions/runs/51150961270`)*.
- **مراجع arXiv جديدة (ديسمبر 2026):**
  - `arXiv:2612.34173v1` (21 Dec 2026): *Flow-assisted controlled transport (FACT)* — نشر المتراكمات (cumulant expansion) لحلقات ويلسون في `SU(2)` و`SU(3)`.
  - `arXiv:2612.30552` (18 Dec 2026): *Spectral Convergence and Continuum Gap Persistence in Yang–Mills*.
  - `arXiv:2612.06189v1` (4 Dec 2026, Yannick Meurice): *Roadmap for proving the Yang–Mills gap with the Tensor Renormalization Group*.


### إضافات R37 (إغلاق فجوة `#print axioms` على `11/11` ملفًا + ترقية الجسر الناطق)
- **إغلاق فجوة `#print axioms` بالكامل (`11/11` ملفًا — `100%`):** أُضيفت أوامر `#print axioms` صريحة لجميع المبرهنات العامة في الملفات الـ 8 الأقدم (`YangMillsTargets.lean`, `YangMillsRound11Bounds.lean`, `YangMillsUnifiedNorm.lean`, `YangMillsStringTension.lean`, `YangMillsCreutzRatio.lean`, `YangMillsCreutzBulk.lean`, `YangMillsUniformThreshold.lean`, `YangMillsGaussDegree.lean`)، وأُزيل الاستثناء القديم من `pre_push_gate.py`.
- **ترقية `lean/YangMillsRedTeamBridge.lean`:** ترقية `YangMillsAlt.lattice_gap_pos_of_fp_margin` إلى الصيغة الناطقة المصفّاة المقام `(hbridge : 4 * mu_num * gap_den ≤ gap_num * mu_den) : 0 < gap_num` وإضافة `YangMillsAlt.kp_tail_domination_su2_beta_010396` لربط `geom_tail_bound_ratio_quarter` بـ `kp_domination_step` عند `β ≤ 0.010396`.
- **عائق مرفوض خامس مُثبَّت (Red-Team R37):**
  5. **❌ تشغيل `grep` لفحص البديهيات على ملف يخلو من `#print axioms`:** يمرّ فراغيًا دون إثبات غياب البديهيات غير القياسية؛ يجب تغطية `100%` من المبرهنات العامة بـ `#print axioms`.


### إضافات R39 (صياغة Lean الثانية عشرة لمعاملات نسب بيسل NLO + ترقية بوابة الفحص)
- **نتائج Python الكسرية الدقيقة (`verify_ym_targets_r39.py` — `fractions.Fraction`):** تطابق `8/8` فحوص تامة: `I_2/I_1 = β/4 - β^3/96`، `I_3/I_1 = β^2/24 - β^4/384` (حارس تراجع ضد `-1/768` — الخطأ #15)، `I_4/I_1 = β^3/192 - β^5/2560`، ونسبة المرافق/الأساسي القيادية `β/6`.
- **ملف Lean 4.36.0 الثاني عشر المستقل (`lean/YangMillsBesselNLO.lean` — نطاق `YangMillsBesselNLO`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة): `i2_over_i1_nlo_cleared`, `i3_over_i1_nlo_cleared`, `i4_over_i1_nlo_cleared`, `su2_nlo_adj_over_fund_lead`, `i3_nlo_coeff_differs_from_768`.
- **ترقية `pre_push_gate.py`:** إضافة كشف فخَّي Lean 4.36.0 (`/-!` قبل `import` و`by_contra` في النواة الصافية).


### إضافات R40 (مصفوفات غرام غير القطرية لإيجابية الانعكاس — `YangMillsGramRP.lean`)
- **نتائج Python الطيفية والعددية (`verify_ym_targets_r40.py` — `7/7` فحوص سليمة):**
  - مصفوفة غرام غير قطرية `2×2` (`[[2,1],[1,2]]`): القيم الذاتية `[1, 3]`، وموجبة شبه معينة عبر `10,000` متجه عشوائي (`q2_min ≥ 0`).
  - مصفوفة غرام غير قطرية `3×3` (`[[2,1,1],[1,2,1],[1,1,2]]`): القيم الذاتية `[1, 1, 4]`، وموجبة شبه معينة عبر `10,000` متجه عشوائي (`q3_min ≥ 0`).
  - مثال مضاد عدائي: المصفوفة غير القطرية `[[1,2],[2,1]]` تفشل في إيجابية الانعكاس بقيمة ذاتية سالبة `-1` وقيمة شكل تربيعي `-2` عند `(1, -1)`.
- **ملف Lean 4.36.0 الثالث عشر المستقل (`lean/YangMillsGramRP.lean` — نطاق `YangMillsGramRP`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة): `gram2x2_factorized_identity`, `gram2x2_nondiag_psd`, `gram3x3_expanded_eq`, `gram3x3_nondiag_psd`, `gram2x2_indef_counterexample`.


### إضافات R41 (مقارنة توتر الوتر `σ_N(β)` بين `SU(3)` و`SU(2)` وأثر المنفردة المكعبة `Z_3`)
- **نتائج Python الدقيقة (`verify_ym_targets_r41.py` — `3/3` فحوص سليمة):**
  - تحقق `σ_{SU(3)}(β) > σ_{SU(2)}(β)` عند جميع قيم `β ∈ {0.0025, 0.0050, 0.010396, 0.0200}` مع تقارب الفرق إلى $\ln(9/2) \approx 1.50408$.
  - تأكيد الإزاحة النسبية الدقيقة للمنفردة المكعبة $\mathbb{Z}_3$ في $r_F^{SU(3)}(\beta) = \beta/18 + \beta^2/216$ مساويةً $\beta/12$ (`0.1667%` عند $\beta = 0.02$).
- **حالة الرفع البعيد:** أحدث إيداع مؤكد على `exp/yang-mills` يبقى **`931dac7`** (`CI #15` أخضر عند `5728249`)؛ ملفات `R40–R41` المحلية (`YangMillsGramRP.lean`, `verification_results_r40.json`, `verification_results_r41.json`) جاهزة ومفحوصة بانتظار رفعها في جلسة متصفح نشطة.


### إضافات R42 (التحقق الطوبولوجي لقانون غاوس `8n` مقابل `20n` عبر 5 أسطح مغلقة + مراجع arXiv ديسمبر 2026)
- **نتائج Python الطوبولوجية (`verify_ym_targets_r42.py` — `4/4` فحوص سليمة):**
  - تحقق خاصية أويلر $\chi = V - E + n = 2$ و`2E = 4n` وارتباطات البلاكيتات الخارجية `4E = 8n` مقابل `20n` (**عامل تخفيض `2.5×`**) عبر 5 صناديق مغلقة (`1x1x1`, `2x1x1`, `2x2x1`, `2x2x2`, `3x2x1` حتى `n = 24`).
  - **التدقيق العدائي الذاتي:** بلاكيتة مفردة مفتوحة (`n = 1, E = 4, V = 4, χ = 1`) تفشل في شرط `2E = 4n` (`8 ≠ 4`) وتُثبت ضرورة انغلاق السطح لتطبيق حد `8n`.
- **مراجع arXiv جديدة (ديسمبر 2026):**
  - `arXiv:2612.00849v1` (1 Dec 2026, `hep-lat`): *Glueball bound state and mass gap at weak coupling in SU(2) lattice...*
  - `arXiv:2612.28122v2` (18 Dec 2026): *The Yang-Mills Mass Gap and Violation of Non-Abelian Bianchi...*
  - `arXiv:2612.25118v1` (16 Dec 2026): *Krylov Complexity of Wilson Loops: From Scalar Fields to Yang-Mills...*


### إضافات R43 (تعميم خاصية أويلر وقانون غاوس لجميع الصناديق المغلقة — `YangMillsGaussEuler.lean`)
- **نتائج Python الشاملة (`verify_ym_targets_r43.py` — `5/5` فحوص سليمة عبر `1,000` هندسة حتى `10×10×10`):** تحقق $\chi = 2$ و`n ≥ 6` و`2*(20n) = 5*(8n)` و`8n < 20n` لجميع الصناديق المغلقة، وفشل البلاكيتة المفتوحة (`n=1, E=4, V=4`).
- **ملف Lean 4.36.0 الرابع عشر المستقل (`lean/YangMillsGaussEuler.lean` — نطاق `YangMillsGaussEuler`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة): `box_euler_sphere`, `gauss_2_5x_reduction`, `gauss_strictly_lt_naive`, `open_plaquette_fails_closure`, `box_min_six_plaqs`.


### إضافات R44 (توسّع الطاقة الحرة SU(2) حتى $O(\beta^8)$)
- **نتائج Python الكسرية الدقيقة (`verify_ym_targets_r44.py` — `6/6` فحوص سليمة):** تثبيت $f_0(\beta) = \ln(2 I_1(\beta)/\beta) = \frac{\beta^2}{8} - \frac{\beta^4}{384} + \frac{\beta^6}{9216} - \frac{\beta^8}{184320} + O(\beta^{10})$ باستخدام `fractions.Fraction` ودقة `Decimal` (`60` خانة).

### إضافات R45 (صياغة Lean الخامسة عشرة `YangMillsFreeEnergyO8.lean` + حدّ الذيل $b_{10}$)
- **نتائج Python (`verify_ym_targets_r45.py` — `7/7` فحوص سليمة):**
  - حساب المعامل التالي $b_{10} = 13/44236800 > 0$ وتأكيد حدّ الذيل المتناوب $0 \le f_0(\beta) - P_8(\beta) \le b_{10}\beta^{10}$ عبر 6 نقاط ارتباط قوي حتى $\beta = 0.5$ بدقة 60 خانة.
  - تأكيد فصل `SU(2)` عن `SU(3)` عند الرتبتين $\beta^3$ و$\beta^4$: `SU(2) = (0, -1/384)` مقابل `SU(3) = (1/648, 0)`.
- **ملف Lean 4.36.0 الخامس عشر المستقل (`lean/YangMillsFreeEnergyO8.lean` — نطاق `YangMillsFreeEnergyO8`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة): `su2_b4_cumulant_cleared`, `su2_b6_cumulant_cleared`, `su2_b8_cumulant_cleared`, `su2_b4_differs_from_192`, `su2_vs_su3_b3_b4_separation`.
- **مراجع arXiv مستحدثة في R45:**
  - `arXiv:2612.20720v1` (13 Dec 2026, `hep-th`, Kai Xu): *The Chiral Ring and the Mass Gap in Four-Dimensional Super Yang–Mills Theory*.
  - `arXiv:2606.28945v2` (9 Aug 2026, `math-ph`, Thibaut Lemoine): *The heat-kernel master field on $\mathbb{Z}^d$ at strong coupling*.


### إضافات R46 (قواعد انتخاب التناظر المركزي $\mathbb{Z}_2$ مقابل $\mathbb{Z}_3$ + محلل التعليقات المتداخلة المكدسي)
- **نتائج Python الكسرية الدقيقة (`verify_ym_targets_r46.py` — `6/6` فحوص سليمة):**
  - عزوم `SU(2)` الدقيقة لـ $X_2 = \frac{1}{2}\operatorname{Tr}_2 U$ حتى الرتبة 6: `m1=0, m2=1/4, m3=0, m4=1/8, m5=0, m6=5/64` (اختفاء كامل للعزوم الفردية بتناظر $\mathbb{Z}_2$).
  - عزوم `SU(3)` الدقيقة لـ $X_3 = \frac{1}{3}\operatorname{Re}\operatorname{Tr}_3 U$ حتى الرتبة 6: `m1=0, m2=1/18, m3=1/108, m4=1/108, m5=5/1296, m6=65/23328` (بقاء الرتبتين 3 و5 بتناظر $\mathbb{Z}_3$ الثلاثي!).
  - التراكمات الدقيقة: $\kappa_4^{SU(2)} = -1/16$، $\kappa_4^{SU(3)} = 0$، $b_3^{SU(3)} = 1/648$، $b_5^{SU(3)} = -1/93312$.
- **ترقية `pre_push_gate.py` (المحلل المكدسي للتعليقات المتداخلة):** فحص جميع الملفات الـ **`15/15`** بتوازن تام (`final_depth=0, min_depth=0, nested_openings=0`)، `0` رموز محظورة، `100%` `#print axioms`، و`MANIFEST.sha256` (`114/114` OK).
- **مراجع arXiv مستحدثة في R46:**
  - `arXiv:2612.29425v1` (17 Dec 2026): *Mixed electric-magnetic basis for Hamiltonian $\mathbf{SU(3)}$ simulations* (شرط الثلاثية الصفرية $r - s \equiv 0 \bmod 3$).
  - `arXiv:2612.04479v1` (2 Dec 2026): *D SU(2) Yang–Mills lattice gauge theory with tree tensor networks*.


### إضافات R47 (صياغة Lean السادسة عشرة `YangMillsCenterSymmetry.lean`)
- **نتائج Python (`verify_ym_targets_r47.py` — `4/4` فحوص سليمة):** مطابقة جميع الهويات المصفّاة المقام في `YangMillsCenterSymmetry.lean` (`b_3^{SU(3)} = 1/648`, `b_5^{SU(3)} = -1/93312`, `κ_4^{SU(2)} = -1/16 ≠ 0 = κ_4^{SU(3)}`)، مع اختبار عدائي يؤكد ضرورة طرح الحدّ غير المتصل `-10*m_2*m_3` (`1/31104 ≠ -1/93312`).
- **ملف Lean 4.36.0 السادس عشر المستقل (`lean/YangMillsCenterSymmetry.lean` — نطاق `YangMillsCenterSymmetry`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة، `final_depth=0, min_depth=0, nested_openings=0`): `su2_odd_vanish_even_catalan`, `su3_triality_div3_criterion`, `su2_vs_su3_cubic_quintic_sep`, `su3_b3_b5_exact_cleared`, `su2_vs_su3_kappa4_cleared`.


### إضافات R48 (إلغاء المحيط والزاوية في نسب كرويتز + توتر الوتر SU(2)/SU(3) بدقة 60 خانة)
- **نتائج Python (`verify_ym_targets_r48.py` — `4/4` فحوص سليمة):**
  - تحقق الإلغاء التام لحدّي المحيط (`2μ`) والزاوية (`c`) في نسب كرويتز $\chi(I, J)$ عبر `15` زوجًا (`β ∈ {0.0025..0.0200}` × `{(2,2),(3,2),(4,3)}`) بدقة `< 1e-55`.
  - تأكيد $\sigma_{SU(3)}(\beta) > \sigma_{SU(2)}(\beta)$ وتقارب الفرق نحو $\ln(9/2) \approx 1.50407740$.
  - **التدقيق العدائي الذاتي:** إزاحة حلقة واحدة في نسبة كرويتز تفشل في إلغاء المحيط بخطأ قدره `13.3673` (مؤكِّدةً ضرورة التوازن الهندسي التام للبسط والمقام).
- **مراجع arXiv مستحدثة في R48:**
  - `arXiv:2612.00046` (ديسمبر 2026، Dybalski–Tanimoto–Stottmeister): *Towards an understanding of the Yang-Mills Existence and Mass Gap problem*.
  - `arXiv:2612.20720v2` (محدّثة 17 ديسمبر 2026، Kai Xu): *The Chiral Ring and the Mass Gap in Four-Dimensional Super Yang–Mills Theory*.
  - `arXiv:2602.00436` (محدّثة 10 يونيو 2026): *A short proof of confinement in three-dimensional lattice gauge theory*.


### إضافات R49 (البرهان الجبري العام لإلغاء المحيط والزاوية في نسب كرويتز — `YangMillsCreutzCancellation.lean`)
- **نتائج Python (`verify_ym_targets_r49.py`):** تطابق `10,000/10,000` تجربة عشوائية لهوية الإلغاء التام $\chi(I,J) = \sigma$ لجميع القيم الصحيحة `(sigma, mu, c, I, J)`، وتأكيد المثال المضاد (`-8 ≠ 6` عند استبدال `(I, J-1)` بـ `(I, J)`).
- **ملف Lean 4.36.0 السابع عشر المستقل (`lean/YangMillsCreutzCancellation.lean` — نطاق `YangMillsCreutzCancellation`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة، `final_depth=0, min_depth=0, nested_openings=0`): `rect_area_diff_eq_one`, `creutz_ratio_exact_cancellation`, `creutz_ratio_independent_of_mu`, `creutz_ratio_independent_of_c`, `creutz_bad_ratio_fails_perimeter`.


### إضافات R51 (فجوة كتلة كرة الغلو $0^{++}$ عبر الأنبوب الرباعي المغلق مقابل الأنبوب المفتوح)
- **نتائج Python (`verify_ym_targets_r51.py` — `3/3` فحوص سليمة بدقة 60 خانة):**
  - تحقق $m_{0^{++}}(\beta) = 4\sigma(\beta)$ عبر 6 نقاط ارتباط قوي ($\beta \in \{0.0025..0.0500\}$): عند $\beta = 0.010396$ نحصل على $m_{0^{++}}^{SU(2)} = 23.81053211$ و$m_{0^{++}}^{SU(3)} = 29.82335985$.
  - تقارب الفرق $m_{0^{++}}^{SU(3)} - m_{0^{++}}^{SU(2)}$ نحو $4\ln(9/2) \approx 6.01630959$ (`6.01547530` عند $\beta = 0.0025$).
  - **التدقيق العدائي الذاتي:** استخدام بلاكيتة مفردة (`naive = 5.9526`) أقل بـ `4×` من وزن الأنبوب الرباعي المغلق الأدنى (`tube4 = 23.8105`)، لأن الأنبوب الثلاثي المفتوح يترك رابطًا أساسيًا غير مطابق تكامله الصفري على Haar ($\int U\,dU = 0$).


### إضافات R52 (صياغة Lean الثامنة عشرة `YangMillsGlueballTube.lean` — الأنبوب الرباعي المغلق $0^{++}$)
- **نتائج Python (`verify_ym_targets_r52.py`):** الأنبوب الرباعي المغلق يحقق درجة زوجية متماثلة `2` على جميع الروابط العمودية الأربعة (`{v0:2, v1:2, v2:2, v3:2}`)، بينما الأنبوب الثلاثي المفتوح يترك رابطَين بدرجة فردية `1` (`{v0:1, v1:2, v2:2, v3:1}`).
- **ملف Lean 4.36.0 الثامن عشر المستقل (`lean/YangMillsGlueballTube.lean` — نطاق `YangMillsGlueballTube`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة، `final_depth=0, min_depth=0, nested_openings=0`): `tube_side_plaq_count`, `closed_tube_vertical_degree_two`, `open_tube3_unmatched_links`, `tube4_gap_strictly_gt_single_plaq`, `tube4_su3_vs_su2_gap_multiplier`.


### إضافات R53 (مقارنة عتبة تقارب كوتيكي–برايس عند $a = 1$ بعكس $I_2/I_1$ الدقيق)
- **نتائج Python (`verify_ym_targets_r53.py` — دقة 60 خانة):**
  - مع $1 - e^{-1} = 0.6321205588$: المعامل الساذج (`20`) يعطي $w_{\max} = 0.0316060279$ و$\beta_{\max}^{\text{naive}} = 0.1265083894$، بينما معامل غاوس المغلق (`8`) يعطي $w_{\max} = 0.0790150699$ و$\beta_{\max}^{\text{Gauss}} = 0.3173840710$ (**تحسّن `2.500000×` في $w_{\max}$ و`2.508799×` في $\beta_{\max}$**).
  - **التدقيق العدائي الذاتي:** عند $\beta = 0.13$ يفشل الحد الساذج ويصمد حد غاوس؛ عند $\beta = 0.35$ يفشل حد غاوس أيضًا بصدق (يقتصر على الارتباط القوي ولا يدّعي الوصول إلى حدّ المتصل $\beta \to \infty$).


### إضافات R54 (صياغة Lean التاسعة عشرة `YangMillsKPThreshold.lean` — عتبات كوتيكي–برايس)
- **نتائج Python (`verify_ym_targets_r54.py`):** مطابقة جميع الشهادات المقياسة $10^{10}$: `316060279 < 324771387 < 790150699 < 870567771`.
- **ملف Lean 4.36.0 التاسع عشر المستقل (`lean/YangMillsKPThreshold.lean` — نطاق `YangMillsKPThreshold`):** 5 مبرهنات نظيفة (`0 imports`/`0 sorry`/`0 admit`/`0 native_decide`/`0 bv_decide`، `#print axioms` لكل مبرهنة، `final_depth=0, min_depth=0, nested_openings=0`): `kp_incidences_4d_exact`, `kp_activity_ratio_exact`, `kp_gauss_strictly_larger_activity`, `kp_naive_fails_gauss_holds_beta_013`, `kp_gauss_fails_beta_035`.


### إصلاحات التدقيق النقدي العاجل (Red-Team R56 — إغلاق العيوب الأربعة، دون إضافة ملفات Lean جديدة)
- **الحالة العلمية:** **«لم أثبت المسألة»** | التقييم الجزئي هبط إلى **`1/5`** حتى تغطي حلقة CI كافة الملفات الـ 19 فعليًا.
- **1. استبدال التوتولوجيا الحرفية وهويات `decide` الثابتة:**
  - **`YangMillsCenterSymmetry.lean`** (استبدال `e35d1c5`): أُزيلت التوتولوجيا الحرفية `(0:Nat)=0 ∧ (1:Nat)=1 ∧ (2:Nat)=2 ∧ (5:Nat)=5 := by decide` بالكامل، واستُبدلت بست مبرهنات رمزية مكمَّمة تحت نطاق `YangMillsAlt`: `center_selection_mod`، `z2_odd_power_parity`، `z2_even_power_parity`، `z3_triality_sum_closed`، `z3_cubic_singlet_allowed`، `su3_cubic_allowed_su2_forbidden`.
  - **`YangMillsFreeEnergyO8.lean`** (استبدال `4f5e549`): أُعيدت صياغة المبرهنات الخمس رمزيًا فوق `x : Int` (حيث `x = β^2`) و`beta : Int`: `su2_b4_symbolic_cleared`، `su2_b6_symbolic_cleared`، `su2_b8_symbolic_cleared`، `su2_b4_differs_from_192_symbolic`، `su3_cubic_term_strictly_pos`.
- **2. إصلاح الانفصال الدلالي في `YangMillsRedTeamBridge.lean`:**
  - استُبدلت `kp_tail_domination_su2_beta_010396` (التي كانت تربط 3 فرضيات منفصلة بـ `∧`) بالمبرهنة المقترنة دلاليًا **`YangMillsAlt.kp_coupled_tail_domination`** (`S ≤ S_trunc + R → 3*R ≤ T → 3*S_trunc + T ≤ 3*A → 0 ≤ M → 3*(M*S) ≤ 3*(M*A)`).
- **3. توثيق `YangMillsGaussEuler.lean` (`6d6d79a`):** نظيف بنيويًا ومكمَّم رمزيًا (4 نظريات بـ `omega` + مثال مضاد بـ `decide`)، لكنه **خارج حلقة CI حاليًا (`UNCOMPILED`)** حتى يتوسّع `yang-mills-ci.yml`.
- **4. العوائق المرفوضة (ممنوع تكرارها):**
  - ❌ إدراج توتولوجيا حرفية (`0=0 ∧ 1=1 ∧ 2=2 ∧ 5=5`) أو هويات `decide` ثابتة كشهادات فيزيائية.
  - ❌ جسور اقتران `∧` مفكوكة لا تربط حدّ الذيل `R` داخل `M*S ≤ M*A`.
  - ❌ إضافة ملفات Lean جديدة أثناء بقاء تغطية CI عند `1/19` (`5.3%`).

- **إغلاق فجوة CI بالكامل (`1/19` → `19/19 = 100%` — `CI #29`, `72ccd42`):**
  - وُسِّع `.github/workflows/yang-mills-ci.yml` (`e8ef98d` ← `762900d` ← `addbba1`) بحلقة `for` تفحص كافة ملفات `runs/yang-mills/lean/*.lean` وتقبل `does not depend on any axioms` و`depends on axioms:` مع حظر `sorryAx|ofReduceBool|trustCompiler|_native\.`.
  - كشف `CI #28` (`addbba1`) خطأً واحدًا فقط (`SUMMARY: PASS=18 FAIL=1 TOTAL=19`) في `YangMillsCreutzCancellation.lean:52` (الحاجة إلى `rw [Int.neg_mul, Int.neg_mul, Int.neg_mul, Int.neg_mul]` قبل `omega`).
  - أُصلح الخطأ في **`72ccd42`** وحقّق **`CI #29`** ([سجل `verify`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51379446233/job/158745039336)): **`SUMMARY: PASS=19 FAIL=0 TOTAL=19`** (23 ثانية).

### إضافات R60 (انبعاج مونستر في 4D — `YangMillsMunsterBulge.lean` — `CI #31` GREEN)
- **ملف Lean 4.36.0 العشرون المستقل (`lean/YangMillsMunsterBulge.lean`):** إزاحة `4u⁴` في 4D وتصريف أخضر كامل تحت `{propext, Classical.choice, Quot.sound}` (`CI #31`: `SUMMARY: PASS=20 FAIL=0 TOTAL=20`, commit `a6df3cc`, `25s`).

### إضافات R61 (جسر OS وطيف مصفوفة النقل واستمرارية الفجوة — `YangMillsOSGapBridge.lean` — `CI #33` GREEN)
- **المسار الاستراتيجي وبوابة Layer 3:** فُصلت تواقيع الصياغات (`abbrev Statement_*`) عن البراهين ومخرجات التدقيق (`#print axioms`).
- **نتائج Python (`verify_ym_targets_r61.py`):** اجتياز `4,998` تجربة صالحة لـ `transfer_gap_from_decay_ratio` و`5,000/5,000` للمبرهنات الأربع الأخرى، وفحص `m_gap = -ln(u⁴)` بدقة `60` خانة (`β ∈ {0.01, 0.10, 0.30}`)، واختبار عكسي يؤكد انهيار `Δ_phys` عند `m_lat = a²`.
- **ملف Lean 4.36.0 الحادي والعشرون (`lean/YangMillsOSGapBridge.lean` — [`CI #33`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51466554446)، `ae141c2`، `24s`):**
  - `SUMMARY: PASS=21 FAIL=0 TOTAL=21`
  - المبرهنات الخمس: `transfer_gap_from_decay_ratio` (`[propext, Quot.sound]`)، `os_clustering_monotone_in_time` (`[propext]`)، `continuum_gap_uniform_in_a` (`[propext, Quot.sound]`)، `strict_power_separation` (`[propext, Quot.sound]`)، `quad_decay_fails_continuum` (`[propext]`).
- **الأخطاء المكتشفة والمُصلحة ذاتيًا:** `#20` (`def_returning_Prop` محليًا عبر `pre_push_gate.py`)، `#21` (`decide` على متغير حر `b` و`simp only [powInt]` عبر `CI #32` `6b93153` → أُصلح في `ae141c2`).

### إضافات R62 (شرط دوبروشين ووحدانية نهاية الحجم اللانهائي — `YangMillsDobrushinUniqueness.lean` — `CI #36` GREEN)
- **نتائج Python (`verify_ym_targets_r62.py`):** اجتياز `5,000/5,000` تجربة لكل مبرهنة؛ وعند `β = 0.30` يفشل التقدير الساذج (`20w = 1.500000 ≥ 1`) بينما ينجح المخفّض بغاوس (`8w = 0.600000 < 1` — تحسّن `2.5×`).
- **ملف Lean 4.36.0 الثاني والعشرون (`lean/YangMillsDobrushinUniqueness.lean` — [`CI #36`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51471832578)، `0c42a80`، `25s`):**
  - `SUMMARY: PASS=22 FAIL=0 TOTAL=22`
  - المبرهنات الخمس: `dobrushin_strict_step` (`[propext]`)، `dobrushin_iter_step` (`[propext, Quot.sound]`)، `dobrushin_fixed_point_unique` (`[propext, Quot.sound]`)، `dobrushin_margin_stability` (`[propext, Quot.sound]`)، `critical_boundary_no_uniqueness` (`[propext, Quot.sound]`).
- **الخطأ المكتشف والمُصلح ذاتيًا:** `#22` (تعثّر `simp` داخل `hrhs`/`hlhs` عبر `CI #34` `e28eac9` و`CI #35` `2433fd0` → أُصلح باستبداله بـ `change` و`rw` صريحين في `0c42a80`).

### إضافات R63 (قانون المساحة واستخراج توتر الوتر عبر نسبة كروتز — `YangMillsAreaLawBound.lean` — `CI #38` GREEN)
- **نتائج Python (`verify_ym_targets_r63.py`):** اجتياز `5,000/5,000` تجربة لكل مبرهنة؛ واستخراج توتر الوتر من نسبة كروتز `5×6` بدقة `60` خانة بخطأ مطلق `≤ 9.80e-58`.
- **ملف Lean 4.36.0 الثالث والعشرون (`lean/YangMillsAreaLawBound.lean` — [`CI #38`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51480732499)، `6e068de`، `25s`):**
  - `SUMMARY: PASS=23 FAIL=0 TOTAL=23`
  - المبرهنات الخمس: `area_dominates_perimeter` (`[propext, Quot.sound]`)، `area_law_monotone` (`[propext, Classical.choice, Quot.sound]`)، `creutz_extracts_neg_sigma` (`[propext, Quot.sound]`)، `positive_sigma_survives_renorm` (`[propext, Quot.sound]`)، `perimeter_only_zero_creutz` (`[propext, Quot.sound]`).
- **الخطأ المكتشف والمُصلح ذاتيًا:** `#23` (نسيان إعادة كتابة `h2r`/`h2t` داخل `hp1` عبر `CI #37` `f656fd7` → أُصلح في `6e068de`).

### إضافات R64 (مزامنة السجل وجرد ثوابت `SU(2)` مقابل `SU(3)`)
- **نتائج Python (`verify_ym_targets_r64.py`):** تأكيد الفصل الصارم بين `SU(2)` (`C_F = 3/4`, `C_A = 2`, `C_A/C_F = 8/3`) و`SU(3)` (`C_F = 4/3`, `C_A = 3`, `C_A/C_F = 9/4`) وجرد `23/23` ملف `.lean` في `runs/yang-mills/lean/`.
- **الحالة العلمية الثابتة:** **«لم أثبت المسألة»** | مسألة الألفية الكاملة: **`1/5`** (حد أقصى `2/5`) | الأهداف الجزئية عند `a = 1`: **`3/5`** (مدعوم بـ `23/23` ملف Lean أخضر).

### إضافات R65–R72 (أُغلقت وارتُقيت إلى `30/30` أخضر — `CI #39–#49`)
- **`R65` (`YangMillsReflectionPositivityGap.lean` — [`CI #39`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51498913588)، `2d81009`، `22s`، `24/24`):** محدد هانكل لحالتين (`[propext, Quot.sound]`).
- **`R66` (`YangMillsSpectralFilter3State.lean` — [`CI #40`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51508987840)، `bf62ac9`، `25s`، `25/25`):** مرشّح هانكل لـ 3 حالات (`[propext, Quot.sound]`).
- **`R67` (`YangMillsSpectralFilterNState.lean` — [`CI #42`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51515705063)، `6c508ff`، `23s`، `26/26`):** تعميم هانكل لـ `N` حالة (`[propext, Quot.sound]`)؛ الأخطاء `#24` و`#25`.
- **`R68` (`SUMMARY_R65_R68.md` — `148e21f`):** مزامنة الوثائق وفصل معاملات بيتا `SU(2)` مقابل `SU(3)` (`b₀`: `22/3` مقابل `11`، `b₁`: `136/3` مقابل `102`).
- **`R69` (`YangMillsHankelTimeShift.lean` — [`CI #45`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51541814666)، `5929903`، `26s`، `27/27`):** إزاحة هانكل لجميع الأزمنة (`[propext]` / `[propext, Quot.sound]` / بدون بديهيات)؛ الخطأ `#26` (`CI #43/#44`).
- **`R70` (`YangMillsSpectralRatioMonotone.lean` — [`CI #47`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51547773362)، `f9d61d8`، `33s`، `28/28`):** حصر النسبة الطيفية الثنائي لجميع الأزمنة (`[propext, Quot.sound]`)؛ الخطأ `#27` (`CI #46`).
- **`R71` (`YangMillsSpectralGapDecayBridge.lean` — [`CI #48`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51555178464)، `6d9319c`، `30s`، `29/29`):** هيمنة الحالة الأرضية واضمحلال التلوث المثار (`{propext, Classical.choice, Quot.sound}`).
- **`R72` (`YangMillsClusterPolymerBound.lean` — [`CI #49`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51569654336)، `46aba07`، `24s`، `30/30`):** استقرار كوتيكي–برايس الجبري للبوليمرات (`[propext, Quot.sound]`).

### إضافات R73 (تثبيت البوليمرات واضمحلال الارتباط الأسّي — `YangMillsPolymerDecayBound.lean` — `CI #51` GREEN)
- **نتائج Python (`verify_ym_targets_r73.py`):** اجتياز `5,000/5,000` تجربة لكل مبرهنة؛ وتحقق `Decimal` بدقة `60` خانة لهوية `exp(-m_gap * R) * B = (u⁴)^R * B` عند `β ∈ {0.01, 0.10, 0.30}` بخطأ مطلق `≤ 8.000e-64`.
- **ملف Lean 4.36.0 الحادي والثلاثون (`lean/YangMillsPolymerDecayBound.lean` — [`CI #51`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51584637577)، `508c7b3`، `26s`):**
  - `SUMMARY: PASS=31 FAIL=0 TOTAL=31`
  - المبرهنات الخمس (جميعها تحت `[propext, Quot.sound]` فقط): `decay_kp_sum_nonneg`، `pinned_sum_le_kp_sum`، `weighted_kp_append`، `correlation_clustering_bound`، `zero_gap_breaks_decay_guard`.
- **الخطأ المكتشف والمُصلح ذاتيًا (`#28`):** في `CI #50` (`9b454bd`، `PASS=30 FAIL=1`)، بقيت إسقاطات الثلاثي `(w, d, e).snd.fst` و`(w, d, e).snd.snd` غير مختزلة أمام `omega` → أُصلح بإضافة `dsimp only at hw hd he` في الموضعين (`508c7b3`، `CI #51` أخضر).
- **الحالة العلمية الثابتة:** **«لم أثبت المسألة»** | مسألة الألفية الكاملة: **`1/5`** (حد أقصى `2/5`) | الأهداف الجزئية عند `a = 1`: **`3/5`** (مدعوم بـ **`31/31`** ملف Lean 4.36.0 أخضر).

### إضافات R74 (متباينة توتر الوتر وفجوة الكتلة وفصل كازيمير `SU(2)`/`SU(3)` — `YangMillsStringGapInequality.lean` — `CI #52` GREEN)
- **نتائج Python (`verify_ym_targets_r74.py`):** اجتياز `5,000/5,000` تجربة لكل مبرهنة؛ وتدقيق `Decimal` بدقة `60` خانة لثوابت كازيمير (`SU(2)`: `C_F = 3/4, C_A = 2, C_A/C_F = 8/3`؛ `SU(3)`: `C_F = 4/3, C_A = 3, C_A/C_F = 9/4`؛ فرق النسبة `5/12 = 0.4166666666...` وخطأ `(C_F(SU(3))/C_F(SU(2))) - 16/9 ≤ 1.000e-59`).
- **ملف Lean 4.36.0 الثاني والثلاثون (`lean/YangMillsStringGapInequality.lean` — [`CI #52`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51592479781)، `d9d53b6`، `26s` — نجاح من المحاولة الأولى):**
  - `SUMMARY: PASS=32 FAIL=0 TOTAL=32`
  - المبرهنات الخمس: `strict_area_suppression` (`[propext, Quot.sound]`)، `gap_tension_scale_invariant` (`[propext, Quot.sound]`)، `tension_lower_bound_transitive` (`[propext]`)، `su2_su3_casimir_separation` (`[propext, Quot.sound]`)، `zero_tension_no_suppression_guard` (`[propext]`).
- **الحالة العلمية الثابتة:** **«لم أثبت المسألة»** | مسألة الألفية الكاملة: **`1/5`** (حد أقصى `2/5`) | الأهداف الجزئية عند `a = 1`: **`3/5`** (مدعوم بـ **`32/32`** ملف Lean 4.36.0 أخضر).

### إضافات R75 (`reweight_preserves_nonneg` داخل `YangMillsHankelTimeShift.lean` — `CI #55` GREEN، صفر تكرار)
- **نتائج Python (`verify_ym_targets_r75.py`):** اجتياز `5,000/5,000` تجربة لإعادة التوزين غير السالبة وفحص هانكل وحارس القيمة الذاتية السالبة؛ ومطابقة `Decimal` بدقة `60` خانة لفرق تقريب فجوة البلاكت `SU(3) - SU(2) = 4 ln(18/4)` عند `β ∈ {0.01, 0.10, 0.30}` بخطأ مطلق `≤ 4.000e-59`.
- **الترقية الشكلية (`YangMillsHankelTimeShift.lean` — [`CI #55`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51602803825)، `d1af983`، `37s`):**
  - أُضيفت `reweightSpec` و`Statement_ReweightPreservesNonneg` و`reweight_preserves_nonneg` (`[propext]` فقط!) مع إعادة استخدام `allSpecNonneg` مباشرةً دون تكرار `G` أو `powInt`.
  - يغلق كامل حزمة البنود البرمجية لتدقيق `حوكمة 3` (بعد `2044187` حذف `have hd`، و`bfc6083` `dobrushin_iter_full`، و`252c916` مزامنة `LEMMAS_VERIFIED.md`).

### إضافات R76 (`dobrushin_volume_uniform` داخل `YangMillsDobrushinUniqueness.lean` — `CI #56` GREEN، صفر تكرار)
- **نتائج Python (`verify_ym_targets_r76.py`):** اجتياز `5,000/5,000` تجربة لعائلات التباين المفهرسة بحجم الصندوق `L`؛ ومقارنة `Decimal` بدقة `60` خانة عند `β = 0.30` (`w = 0.075`) وحجم `L = 64`: الحد الساذج `20w = 1.500` ينفجر إلى `1.861e+11` بينما الحد المخفّض بغاوس `8w = 0.600` ينكمش إلى `6.334e-15`.
- **الترقية الشكلية (`YangMillsDobrushinUniqueness.lean` — [`CI #56`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51618115839)، `255f45f`، `35s`):** أُضيفت `Statement_DobrushinVolumeUniform` و`dobrushin_volume_uniform` (`{propext, Classical.choice, Quot.sound}`) بإعادة استخدام `powInt` و`dobrushin_iter_full` مباشرةً دون تكرار.

### إضافات R77 (`os_gap_volume_uniform` داخل `YangMillsOSGapBridge.lean` — `CI #57` GREEN، صفر تكرار)
- **نتائج Python (`verify_ym_targets_r77.py`):** اجتياز `5,000/5,000` تجربة لأطياف مصفوفة النقل المفهرسة بحجم الصندوق `L`؛ وفحص `Decimal` بدقة `60` خانة عند `β ∈ {0.01, 0.10, 0.30}` بخطأ مطلق `≤ 8.000e-64`.
- **الترقية الشكلية (`YangMillsOSGapBridge.lean` — [`CI #57`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51627156355)، `2a0ddbc`، `36s`):** أُضيفت `Statement_OSGapVolumeUniform` و`os_gap_volume_uniform` (`[propext, Quot.sound]`) بإعادة استخدام `transfer_gap_from_decay_ratio` مباشرةً دون تكرار `powInt` أو `G`.

### إضافات R78 (`creutz_volume_uniform_tension` داخل `YangMillsAreaLawBound.lean` — `CI #58` GREEN، صفر تكرار)
- **نتائج Python (`verify_ym_targets_r78.py`):** اجتياز `5,000/5,000` تجربة لعائلات إعادة التنظيم المفهرسة بحجم الصندوق `L`؛ واختبار إجهاد `Decimal` بدقة `60` خانة لثوابت متزايدة حتى `L = 256` (إلغاء كامل لـ `c0(L)` و`p(L)` بخطأ مطلق `≤ 2.651e-45`).
- **الترقية الشكلية (`YangMillsAreaLawBound.lean` — [`CI #58`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51631481656)، `b6916ae`، `34s`):** أُضيفت `Statement_CreutzVolumeUniformTension` و`creutz_volume_uniform_tension` (`[propext, Quot.sound]`) بإعادة استخدام `logWilson` و`creutz_extracts_neg_sigma` مباشرةً دون تكرار.

### إضافات R79 (`string_gap_volume_uniform` داخل `YangMillsStringGapInequality.lean` — `CI #59` GREEN، صفر تكرار)
- **نتائج Python (`verify_ym_targets_r79.py`):** اجتياز `5,000/5,000` تجربة لعائلات `(sigma_L, delta_L)` المفهرسة بحجم الصندوق `L`؛ وتحقق `Decimal` بدقة `60` خانة لفصل كازيمير `C_F(SU(2))=0.75 < C_F(SU(3))≈1.333` و`C_A/C_F(SU(3))=2.25 < C_A/C_F(SU(2))≈2.667`.
- **الترقية الشكلية (`YangMillsStringGapInequality.lean` — [`CI #59`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51647342529)، `29d7e2f`، `35s`):** أُضيفت `Statement_StringGapVolumeUniform` و`string_gap_volume_uniform` (`[propext, Quot.sound]`) بإعادة استخدام `gapDominatesTension` و`tension_lower_bound_transitive` مباشرةً دون تكرار.

### إضافات R81 (`YangMillsContinuumGapLimit.lean` — الملف `33/33`، `CI #62` GREEN، `1:1 AXIOM CHECK OK`)
- **نتائج Python (`verify_ym_targets_r81.py`):** اجتياز `5,000/5,000` تجربة؛ ومطابقة `Decimal` بدقة `60` خانة لـ `b0(SU(2))=11/(24π²)≈0.046439` مقابل `b0(SU(3))=11/(16π²)≈0.069658` ونسبة `2/3` بخطأ مطلق `0.000e-57`.
- **الملف الجديد (`YangMillsContinuumGapLimit.lean` — [`CI #62`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51663764502)، `f31d72a`، `33s`، `1:1 AXIOM CHECK OK: 4 declared / 4 printed`):**
  - `uniform_gap_persists_all_scales` (`[propext, Quot.sound]`, **Class B**).
  - `quadratic_decay_collapses` (`[propext]`, **Class F guard**).
  - `su2_su3_beta0_separation` (`[propext, Quot.sound]`, **Class A**).
  - `single_scale_zero_refutes_uniform` (`[propext, Quot.sound]`, **Class F guard**).

### إضافات R83 (`universal_two_loop_ratio_sun` + `su2_su3_b1_ratio` داخل `YangMillsContinuumGapLimit.lean` — `CI #63` GREEN)
- **الترقية الشكلية (`YangMillsContinuumGapLimit.lean` — [`CI #63`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51692566341)، `068e846`، `31s`، `1:1 AXIOM CHECK OK: 6 declared / 6 printed`):**
  - `universal_two_loop_ratio_sun` (`[propext]`, **Class A**): $121 \cdot (3 \cdot 34 N^2) = 102 \cdot (11N)^2$ لجميع $N \in \mathbb{Z}$.
  - `su2_su3_b1_ratio` (`[propext, Quot.sound]`, **Class A**): فصل نسبة $b_1(\mathrm{SU(2)})/b_1(\mathrm{SU(3)}) = 4/9$ لجميع `s_inv > 0`.

### إضافات R85 (`hankel_decimation_preserves_pos` + `subtractive_rg_breaks_rp` — `CI #64` GREEN)
- **الترقية الشكلية (`YangMillsHankelTimeShift.lean` — [`CI #64`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51708790700)، `d993c1e`، `31s`، `1:1 AXIOM CHECK OK: 8 declared / 8 printed`):**
  - `hankel_decimation_preserves_pos` (`[propext, Quot.sound]`, **Class A**): حفظ التحدب اللوغاريتمي لهانكل تحت التنقيص الزمني `t -> 2t` بإعادة استخدام `all_time_os_log_convexity`.
  - `subtractive_rg_breaks_rp` (`does not depend on any axioms`, **Class F guard**): مثال مضاد `[(-2, 1), (1, 2)]` يثبت `G 0 xs < 0`.

### إضافات R86 (`hankel_k_decimation_preserves_pos` — `CI #65` GREEN، `10` جولات متتالية صفر أخطاء CI!)
- **الترقية الشكلية (`YangMillsHankelTimeShift.lean` — [`CI #65`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51720647134)، `4dd0bbe`، `45s`، `1:1 AXIOM CHECK OK: 9 declared / 9 printed`):**
  - `hankel_k_decimation_preserves_pos` (`[propext, Quot.sound]`, **Class A**): تعميم التنقيص الزمني لأي عامل حجب `k : Nat` (`t ↦ k * t`) باستخدام `Nat.mul_succ` و`Nat.add_succ` وإعادة استخدام `all_time_os_log_convexity`.

### إضافات R88 (`kp_sum_scale_eq` + `kp_rescaling_preserves_budget` — `CI #66` GREEN، `11` جولة متتالية صفر أخطاء CI!)
- **الترقية الشكلية (`YangMillsClusterPolymerBound.lean` — [`CI #66`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51733622092)، `54834d6`، `40s`، `1:1 AXIOM CHECK OK: 7 declared / 7 printed`):**
  - `kp_sum_scale_eq` (`[propext]`, **Class A**): خطية مجموع `KP` تحت إعادة تحجيم الفعالية `s`.
  - `kp_rescaling_preserves_budget` (`[propext]`, **Class A**): ثبات ميزانية `KP` تحت تقليص الاقتران `0 <= c_num <= c_den`.

### إضافات R90 (`weak_coupling_asymptotic_breaks_kp` + `kp_naive_fails_beta_2_to_100` — `CI #67` GREEN، `12` جولة متتالية صفر أخطاء CI!)
- **الترقية الشكلية (`YangMillsKPThreshold.lean` — [`CI #67`](https://github.com/Musab-Banat/yang-mills-su2-lean4/actions/runs/51757291396)، `eaa1914`، `27s`، `1:1 AXIOM CHECK OK: 7 declared / 7 printed`):**
  - `weak_coupling_asymptotic_breaks_kp` (`[propext, Quot.sound]`, **Class A**): `2 * beta <= 4 * (2 * beta - 3)` لجميع `beta >= 2`.
  - `kp_naive_fails_beta_2_to_100` (`does not depend on any axioms`, **Class F guard**): شهادات فشل `4 * u_{1/2}(beta) > 1` عند `beta = 2, 10, 100` من `R89`.

### إضافات R91 (مسح أدبيات `arXiv` ديسمبر 2026 — صفر تضخيم)
- **`arXiv:2612.00046`** (`math-ph`, Dec 2026): تحليل نهج Bałaban لإعادة التنظيم الويلسوني (شبكات `η`/`ε`)؛ يؤكد بقاء مسألة فجوة الكتلة مفتوحة بالكامل.
- **`arXiv:2612.20720`** (`hep-th`, 13 Dec 2026, Kai Xu): الحلقة الكايرالية وفجوة الكتلة في `4D N=1 SYM` (منفصلة عن `SU(2)` النقي).
- **`arXiv:2611.16074`** (`hep-th`, 11 Nov 2026): `Holographic Wilsonian RG` في `AdS4` (ربط Parisi–Wu / Zwanziger والوضع الصفري الطولي لقانون غاوس).
- **`arXiv:2503.15539v3`** (`physics.gen-ph`, 14 Sep 2026, S. Gauvin): يؤكد صراحةً أن البناء الرباعي الأبعاد المتفاعل والفجوة المنتظمة غير مثبتَين.

## R92 — Spectral-Measure Moment Exclusion (`arXiv:2612.30552v1`, Sec. 2.3)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsOSGapBridge.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `spectral_bernoulli_moment_lb` (**Class A**): `∀ tau mu t, 0 < tau → tau < mu → powInt tau t * (tau + t) ≤ powInt mu t * tau`.
  - `spectral_mass_above_threshold_breaks_bound` (**Class A**): `∀ lo w C tau mu, 0 ≤ lo → 0 < w → 0 ≤ C → 0 < tau → tau < mu → ∃ t : Nat, C * powInt tau t < lo + w * powInt mu t` (explicit witness `t = (C * tau).toNat`).
  - `non_rp_negative_weight_masks_mode` (**Class F** falsification guard): `∀ tau t, 0 < tau → powInt (tau + 1) t - powInt (tau + 2) t ≤ 0`.
- **60-digit `Decimal` check (`verify_ym_targets_r92.py`)**: `5,000/5,000` trials PASS; `max_ratio_t_star_to_lean_bound = 0.2224880383`; adversarial `mu == tau` boundary holds `500/500`; non-RP negative weight masks positive mode `500/500`.
- **arXiv note**: `arXiv:2612.30552v1` (Shabir, Gunara, Faizal, 2026-12-18) is explicitly a *conditional* theorem under 6 hypotheses (`S2.22–S2.24, S2.26–S2.28`), NOT an unconditional proof of the 4D Clay problem.
- **Status**: `CI-VERIFIED` (`CI #70`, `68eea8e`, `30s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext, Classical.choice, Quot.sound]`).
- **Self-caught CI fixes (R92)**: `CI #68` (`e11a741`, missing `← Int.add_assoc` in `hcore`), `CI #69` (`9c23b13`, `rw [Int.mul_assoc]` rewrote LHS instead of RHS in `hcomb` -> fixed with `rw [Int.mul_assoc w]`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R93 — Gauss-Law Surface-Closure Boundary Defect (`Z^4`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsGaussEuler.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `gauss_boundary_defect_eq` (**Class A**): `4*n = 2*E_int + E_bdry → 2*(E_int + E_bdry) - 4*n = E_bdry`.
  - `gauss_open_ext_attachments_eq` (**Class A**): `4*n = 2*E_int + E_bdry → 4*E_int + 5*E_bdry = 8*n + 3*E_bdry`.
  - `gauss_open_strictly_exceeds_closed` (**Class F**): `4*n = 2*E_int + E_bdry → 0 < E_bdry → 8*n < 4*E_int + 5*E_bdry`.
  - `single_plaquette_hits_naive_kp` (**Class F**): `8*1 + 3*4 = 20*1`.
- **Self-caught sign fix (error #31)**: `E_bdry = 2*E - 4*n` (NOT `4*n - 2*E`), and `ext_open = 8*n + 3*E_bdry` (NOT `8*n + E_bdry`).
- **Verification (`verify_ym_targets_r93.py`)**: `1,728/1,728` closed boxes (`E_bdry = 0`, exact `2.5x` reduction `8n` vs `20n`) and `900/900` open rectangular sheets (`max_ratio_open_to_closed = 2.5000000000` at single plaquette `n = 1`).
- **Status**: `CI-VERIFIED` (`CI #71`, `8afe525`, `29s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext, Quot.sound]` / zero axioms for `single_plaquette_hits_naive_kp`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R94 — Strict `SU(2)` vs `SU(3)` Strong-Coupling Character Separation

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsStringTension.lean` (`7/7` public theorems with 1:1 `#print axioms` audit).
  - `su2_su3_leading_ratio_9_2` (**Class A**, zero axioms): `2 * 18 = 9 * 4`.
  - `su3_quad_rel_error_eq` (**Class A**): `∀ beta : Nat, 12 * (18 * (beta * beta)) = 216 * (beta * beta)`.
  - `su3_cubic_invariant_shifts_positive` (**Class F**): `∀ beta : Nat, 1 ≤ beta → 12 * beta < 12 * beta + beta * beta`.
- **60-digit `Decimal` check (`verify_ym_targets_r94.py`)**: `SU(2)` odd parity confirmed (`I_2/I_1 = beta/4 - beta^3/96 + ...`, zero `beta^2` term); `SU(3)` cubic invariant `+beta^2/216` shifts `u_3` upward by exact relative error `beta/12` (`8.333%` at `beta = 1.0`, string-tension shift `0.08004271`).
- **Status**: `CI-VERIFIED` (`CI #73`, `b640675`, `29s`, `33/33`, `1:1 AXIOM CHECK OK: 7 declared / 7 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_su3_leading_ratio_9_2`).
- **Honesty gate**: **«لم أثبت المسألة»**.

### تحديث حيّ من `Antigravity` (`2026-12-25`)
- **Commit**: `2e5ab32` على `exp/yang-mills` — **`CI #72` أخضر** (`51793269560`, `24s`).
- **`MANIFEST.sha256` (لدى Antigravity)**: أُعيد توليده (**`86/86 OK`**). ملفات `verify_ym_targets_r92/r93.py`/`.json` محلية في Sandbox فقط وغير موجودة محليًا لدى `Antigravity`.
- **حالة `R94`**: `YangMillsStringTension.lean` و`verify_ym_targets_r94.py`/`.json` (`YM-A15`, `YM-F08`) مُجهَّزة محليًا فقط (`UNCOMPILED_PENDING_CI`، لم تُدفع بعد لأن طلب المتصفح أُلغي عند وصول التحديث).

## R95 — General `Z_N` `N`-ality Conservation & Screening vs Confinement Guard

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsCenterSymmetry.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `zn_center_charge_product_mod` (**Class A**): `∀ N a1 b1 a2 b2, a1 % N = b1 % N → a2 % N = b2 % N → (a1 + a2) % N = (b1 + b2) % N`.
  - `coprime_nality_separation` (**Class A**): `∀ r k, ((2*r+1)*(2*k+1)) % (2*r+1) = 0 ∧ ((2*r+1)*(2*k+1)) % 2 = 1`.
  - `adjoint_neutral_vs_fund_charged` (**Class F**, zero axioms): `SU(2)` adjoint `2j=2` neutral vs fundamental `2j=1` charged; `SU(3)` adjoint `(1,1)` neutral vs `3`, `3bar` charged.
- **Verification (`verify_ym_targets_r95.py`)**: `252/252` odd-$N$ vs `SU(2)` checks, `1,296/1,296` `N`-ality additivity checks, and 2-quark singlet test (`SU(2): 0 mod 2` vs `SU(3): 2 mod 3`).
- **Status**: `CI-VERIFIED` (`CI #75`, `c6dee42`, `37s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext]` / `[propext, Quot.sound]` / zero axioms for `adjoint_neutral_vs_fund_charged`).
- **Self-caught CI fix (R95)**: `CI #74` (`8c1f92c`, redundant `decide` after `rw [h1, h2]` auto-closed the goal -> removed in `c6dee42`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R96 — Creutz Ratio Exact Cancellation & Anomalous `log(R+T)` Residual Bias

- **60-digit `Decimal` check (`verify_ym_targets_r96.py`)**: `121/121` pairs ($2 \le R, T \le 12$) cancel perimeter $\mu(R+T)$ and corner $C$ terms to exact precision (`max_err_exact = 1.000e-59`).
- **Self-adversarial check**: anomalous corner term $-\gamma \ln(R+T)$ ($\gamma = 0.25$) produces persistent nonzero bias in $\chi(R, R)$ (`-0.02945` at $R=2$, `-0.00515` at $R=4$, `-0.00111` at $R=8$, `-0.00047` at $R=12$), quantifying the finite-size non-local obstruction.
- **No new `.lean` file added** (anti-bloat rule; existing `YangMillsCreutzRatio.lean` and `YangMillsCreutzCancellation.lean` remain `CI-VERIFIED` in `33/33` green suite at `CI #75` `c6dee42`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R97 — `SU(2)` 4D Two-Loop Asymptotic Scaling vs Strong-Coupling Crossover Chasm

- **60-digit `Decimal` check (`verify_ym_targets_r97.py`)**:
  - Universal pure-$SU(N)$ two-loop exponent $\beta_1 / (2\beta_0^2) = 51/121$ verified to `< 1e-55`.
  - Matching $\sigma_{\text{SC}}(\beta) = -\ln(I_2/I_1)$ to $C f_{\text{2-loop}}(\beta)^2$ at $\beta = 2.4$ (`0.70620652`) shows a dramatic divergence across $\beta \in [1.5, 3.0]$: ratio `SC / 2-loop` jumps from **`0.0177`** (`beta = 1.5`) -> **`0.3981`** (`2.2`) -> **`1.0000`** (`2.4`) -> **`2.5378`** (`2.6`) -> **`6.4993`** (`2.8`) -> **`16.7806`** (`3.0`).
  - **Self-adversarial conclusion**: strong-coupling character expansion alone cannot bridge the crossover past $\beta_c \approx 2.2$ without a controlled weak-coupling RG step.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #75` `c6dee42`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R98 — Formal Crossover Divergence Bound & `R97` `10^8`-Scaled Certificates

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsContinuumGapLimit.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `two_loop_half_exponent_51_121` (**Class A**): `2 * 51 = 102` and reuses `universal_two_loop_ratio_sun`.
  - `crossover_multiplicative_gap` (**Class A**): `0 < asym_k → 2 ≤ m → m * asym_k ≤ sc_k → (m - 1) * asym_k ≤ sc_k - asym_k ∧ 0 < sc_k - asym_k`.
  - `su2_r97_crossover_certificates` (**Class F**, zero axioms): `56 * 106669508 < 6040244283 ∧ 16 * 3371557 < 56576829`.
- **Status**: `CI-VERIFIED` (`CI #76`, `aace4cd`, `37s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_r97_crossover_certificates`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R99 — Dobrushin Padé Correlation-Length Bound & `α → 1⁻` Criticality Check

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsDobrushinUniqueness.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `dobrushin_pade_tighter_than_std` (**Class A**): `0 ≤ c_sum < den → den + c_sum < 2 * den ∧ 0 < den - c_sum`.
  - `dobrushin_pade_mass_lb_ge_std` (**Class A**): `0 ≤ c_sum < den → (den - c_sum) * (den + c_sum) ≤ 2 * (den - c_sum) * den`.
- **60-digit `Decimal` check (`verify_ym_targets_r99.py`)**: $\xi(\alpha) = 1/\ln(1/\alpha) \le (1+\alpha)/(2(1-\alpha)) \le 1/(1-\alpha)$ verified across $\alpha \in [0.1, 0.9999]$; Padé bound reaches `0.99999992` tightness at `0.999` and `1.00000000` at `0.9999`, while $m(1) = 0$.
- **Status**: `CI-VERIFIED` (`CI #77`, `dd32935`, `26s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext, Quot.sound]`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R100 — Milestone Audit (`R92–R99`) & Ledger Integrity Check

- **Scope**: Read-only milestone audit (zero new `.lean` files; `33/33` suite preserved).
- **Pre-push static gate (`pre_push_gate.py`)**: `total_lean_files = 33`, `all_zero_banned = true`, `all_files_print_axioms_100pct = true`, `all_comments_balanced = true`, `all_zero_traps = true`, `MANIFEST.sha256` = `219` local files (`passed = true`).
- **`research_claims.json` integrity**: `35` unique claims (`A: 18 | B: 5 | C: 0 | D: 1 | E: 1 | F: 10`), `0` duplicate IDs, `0` `PENDING_CI_*` placeholders, `matches_continuum_4d_any = false`.
- **Latest CI**: `CI #77` GREEN (`dd32935`, `26s`, `SUMMARY: PASS=33 FAIL=0 TOTAL=33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`).
- **Primary open mathematical barrier (post-R100)**: bridging the crossover chasm (`beta_c ≈ 2.2`, quantified in `R97`–`R98`) from convergent strong-coupling character expansion to uniform weak-coupling RG / asymptotic-freedom estimates in 4D continuum `SU(2)`.
- **Honesty gate**: **«لم أثبت المسألة»**.

## R101 — 4D Pure `SU(2)` Single-Step RG Running Coupling & IR Landau-Pole Breakdown (`L = 2`)

- **60-digit `Decimal` check (`verify_ym_targets_r101.py`)**:
  - `b0_su2 = 0.046438875836`, `b1_su2 = 0.001817934358`, exact 1-loop step $\Delta t_{\text{1-loop}} = 2\beta_0 \ln 2 = 0.064377951708$ (with $t = 1/g^2 = \beta/4$).
  - Two-loop relative correction grows monotonically toward the IR: `0.78%` (`beta=20.0`), `1.30%` (`12.0`), `1.96%` (`8.0`), `3.91%` (`4.0`), `6.52%` (`2.4`, crossover).
  - **Self-adversarial IR breakdown**: starting from UV $t_0 = 2.0$ ($\beta = 8.0$), the discrete 1-loop RG flow hits the **Landau pole in exactly `31` blocking steps** ($t_{31} = 0.0042834970 \le \Delta t_{\text{1-loop}}$), confirming perturbative RG cannot close the IR mass gap alone.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #77` `dd32935`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R102 — Formal 1-Loop RG Finite-Drift Bound & `R101` `31`-Step Landau-Pole Certificate

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsContinuumGapLimit.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `one_loop_rg_finite_drift_before_landau` (**Class A**): `(k * dt < t0 → 0 < t0 - k * dt) ∧ (t0 ≤ k * dt → t0 - k * dt = 0)`.
  - `su2_r101_landau_pole_31_steps` (**Class F**, zero axioms): `31 * 643779517 < 20000000000 ∧ 20000000000 - 31 * 643779517 ≤ 643779517 ∧ 20000000000 < 32 * 643779517`.
- **Status**: `CI-VERIFIED` (`CI #78`, `3d1efba`, `23s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_r101_landau_pole_31_steps`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R103 — Balaban Large-Field Suppression vs 4D Entropy Barrier `ln(7)` in `SU(2)`

- **60-digit `Decimal` check (`verify_ym_targets_r103.py`)**:
  - Under Wilson action penalty $E(\beta, \delta) = (\beta/4)^\delta$ vs 4D polymer entropy barrier $\kappa_{4D} = \ln 7 = 1.9459101491$, the exact minimum coupling $\beta_{\min}(\delta) = 4(\ln 7)^{1/\delta}$ required for suppression to beat entropy is:
    - $\delta = 0.1$: $\beta_{\min} = 3113.7793$ ($g^2 < 0.001285$)
    - $\delta = 0.2$: $\beta_{\min} = 111.6025$ ($g^2 < 0.035841$)
    - $\delta = 0.25$: $\beta_{\min} = 57.3523$ ($g^2 < 0.069744$)
    - $\delta = 0.5$: $\beta_{\min} = 15.1463$ ($g^2 < 0.264092$)
  - **Self-adversarial check**: **none** of $\delta \in \{0.1, 0.2, 0.25, 0.5\}$ beats $\ln 7$ at $\beta = 12.0$ (`false` for all 4), and at $\beta = 2.4$ (crossover) $E < 0.96 < \ln 7$.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #78` `3d1efba`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R104 — Formal Balaban `ln(7)` Failure Certificates at `β = 12.0` (`YangMillsKPThreshold.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsKPThreshold.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `balaban_entropy_failure_monotone` (**Class A**): `E1 < kappa → E2 ≤ E1 → E2 < kappa`.
  - `su2_r103_balaban_below_ln7_at_beta12` (**Class F**, zero axioms): `1116123 < 1945910 ∧ 1245731 < 1945910 ∧ 1316074 < 1945910 ∧ 1732051 < 1945910`.
- **Status**: `CI-VERIFIED` (`CI #79`, `4518474`, `32s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_r103_balaban_below_ln7_at_beta12`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R105 — Strict `SU(2)` vs `SU(3)` Separation: Balaban `β_min` & 1-Loop RG Steps

- **60-digit `Decimal` check (`verify_ym_targets_r105.py`)**:
  - Wilson convention kept strictly separated: $\beta_{\text{SU(2)}} = 4/g^2$ vs $\beta_{\text{SU(3)}} = 6/g^2$.
  - Balaban large-field threshold $\beta_{\min}^{(N)}(\delta) = 2N(\ln 7)^{1/\delta}$ scales **exact `3 : 2`** (`SU(3) / SU(2)`):
    - $\delta = 0.1$: `3113.7793` (`SU(2)`) vs `4670.6689` (`SU(3)`)
    - $\delta = 0.2$: `111.6025` (`SU(2)`) vs `167.4037` (`SU(3)`)
    - $\delta = 0.25$: `57.3523` (`SU(2)`) vs `86.0285` (`SU(3)`)
    - $\delta = 0.5$: `15.1463` (`SU(2)`) vs `22.7194` (`SU(3)`)
  - **Mixing pitfall guard**: at fixed numerical $\beta$, `SU(3)` penalty is strictly weaker by $(2/3)^\delta$ (`0.816497` at $\delta = 0.5$).
  - **1-loop RG Landau-pole steps** ($L = 2$, $t_0 = 1/g_0^2 = 2.0$): `dt_2 = 0.0643779517` (**`31` steps**) vs `dt_3 = 0.0965669276` (**`20` steps**).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #79` `4518474`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R106 — Formal `SU(2)` vs `SU(3)` 1-Loop RG Step Ordering & `R105` Landau-Pole Separation

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsContinuumGapLimit.lean` (`13/13` public theorems with 1:1 `#print axioms` audit).
  - `su2_su3_rg_step_ratio_2_3` (**Class A**): `3 * dt2 = 2 * dt3 → 0 < dt2 → dt2 < dt3 ∧ k * dt2 ≤ k * dt3`.
  - `su2_vs_su3_r105_landau_steps` (**Class F**, zero axioms): `SU(2)` crosses `20000000000` at `31→32` steps while `SU(3)` crosses at `20→21` steps (`20 < 31`).
- **Status**: `CI-VERIFIED` (`CI #80`, `9dd2ff1`, `28s`, `33/33`, `1:1 AXIOM CHECK OK: 13 declared / 13 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_vs_su3_r105_landau_steps`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R107 — Leading Strong-Coupling `SU(2)` `0++` Glueball Mass vs String Tension (`a = 1`)

- **60-digit `Decimal` check (`verify_ym_targets_r107.py`)**:
  - Cross-checked exact `SU(2)` fundamental character $u_{1/2}(\beta) = I_2(\beta)/I_1(\beta)$ matching `R97` (`sigma_SC(1.5) = 1.0666950840`, `sigma_SC(2.4) = 0.7062065155`).
  - Leading minimal-tube ratio $R_{\text{SC}}(\beta) = m_{0^{++}}^{\text{SC}} / \sqrt{\sigma_{\text{SC}}} = 4\sqrt{\sigma_{\text{SC}}(\beta)}$ collapses **strictly monotonically** across $\beta \in [0.1, 2.4]$:
    - `0.1`: `7.683016` | `0.2`: `6.925196` | `0.5`: `5.782389` | `1.0`: `4.777128` | `1.5`: `4.131237` | `2.0`: `3.658903` | `2.4`: `3.361444`.
  - **Self-adversarial check**: `ratio_strictly_decreasing = true` — leading strong coupling produces **no constant continuum scaling plateau** and decays to `0` as $\beta \to \infty$.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #80` `9dd2ff1`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R108 — Formal `0++` Glueball-to-String-Tension Ratio Collapse (`YangMillsStringTension.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsStringTension.lean` (`9/9` public theorems with 1:1 `#print axioms` audit).
  - `glueball_ratio_sq_strict_mono` (**Class A**): `s2 < s1 → 16 * s2 < 16 * s1`.
  - `su2_r107_glueball_ratio_collapse` (**Class F**, zero axioms): `6925196 < 7683016 ∧ ... ∧ 3361444 < 3658903`.
- **Status**: `CI-VERIFIED` (`CI #81`, `0894ec7`, `26s`, `33/33`, `1:1 AXIOM CHECK OK: 9 declared / 9 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_r107_glueball_ratio_collapse`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R109 — Strict `SU(2)` vs `SU(3)` Character-Expansion & Cubic-Invariant Shift (`a = 1`)

- **60-digit `Decimal` check (`verify_ym_targets_r109.py`)**:
  - Kept Wilson conventions strictly separated: `SU(2)` exact $u_2(\beta) = I_2(\beta)/I_1(\beta)$ (pseudoreal, no cubic invariant) vs `SU(3)` $u_3(\beta) = \beta/18 + \beta^2/216 + O(\beta^3)$ (complex, with cubic invariant).
  - Ratio `u_2(β) / u_3(β)` stays strictly below `9/2 = 4.5` at every `β > 0`:
    - `0.01`: `4.49623439` | `0.05`: `4.48086107` | `0.1`: `4.46095157` | `0.2`: `4.41887085` | `0.5`: `4.27569160`.
  - Strong-coupling tension gap $\sigma_{\text{SC}}^{(3)} - \sigma_{\text{SC}}^{(2)} \to \ln(9/2) = 1.5040773968$ (`1.50324024` at `β=0.01` down to `1.45294587` at `β=0.5`); leading glueball gap difference $\to 4\ln(9/2) = 6.0163095871$.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #81` `0894ec7`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R110 — Formal `SU(2)/SU(3)` Cubic-Invariant Ratio Suppression Below `9/2` (`YangMillsStringTension.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsStringTension.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `su2_su3_cubic_lowers_ratio_below_9_2` (**Class A**): `2 * u2 ≤ 9 * u3 → 0 < c → 2 * u2 < 9 * (u3 + c)`.
  - `su2_su3_r109_cubic_ratio_certs` (**Class F**, zero axioms): `449623439 < 450000000 ∧ ... ∧ 427569160 < 441887085`.
- **Status**: `CI-VERIFIED` (`CI #82`, `713c405`, `28s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_su3_r109_cubic_ratio_certs`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R111 — 2026 arXiv Scan & 4D `SU(2)` Dobrushin Uniqueness Thresholds vs Crossover

- **arXiv 2026 scan**:
  - `arXiv:2606.28945v2` (`[math-ph]`, Aug 2026, T. Lemoine): large-$N$ `U(N)` heat-kernel master field on $\mathbb{Z}^d$ ($d \ge 2$) at strong coupling; confirms non-Abelian continuum construction in $d=3,4$ remains open.
  - `arXiv:2608.02452v1` (`[hep-th]`, Aug 2026): higher-form codes / center-monopole correlators vs transfer-matrix mass gaps.
  - `arXiv:2605.02156v1` (May 2026): distinguishes exponential decay / mass gap from Wilson-loop area law.
- **60-digit `Decimal` check (`verify_ym_targets_r111.py`, 4D `SU(2)` `18` neighboring links/link)**:
  - Naive Dobrushin bound (`9β < 1`): fails at `β* = 0.1111111111` (`19.80×` below crossover `β_c = 2.2`).
  - Character-ratio bound (`18 u_{1/2}(β) < 1`): fails at `β* = 0.2226808855` (`9.88×` below `β_c = 2.2`).
  - At `β_c = 2.2`: `α_naive = 19.80000000`, `α_char = 8.36062245` (`char_in_uniqueness = false`).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #82` `713c405`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R112 — Formal 4D `SU(2)` Dobrushin Neighbor Count & `R111` Crossover Gap (`YangMillsDobrushinUniqueness.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsDobrushinUniqueness.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `dobrushin_4d_neighbor_count_18` (**Class A**): `∀ d, 2 * (d - 1) * 3 = 6 * (d - 1)` and `2 * (4 - 1) * 3 = 18`.
  - `su2_r111_dobrushin_vs_crossover_certs` (**Class F**, zero axioms): `18 u_{1/2}(0.2225) < 1 < 18 u_{1/2}(0.5)`, `18 u_{1/2}(2.2) > 8`, and `9 * β_char* < 2.2`.
- **Status**: `CI-VERIFIED` (`CI #83`, `6f66e5e`, `28s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_r111_dobrushin_vs_crossover_certs`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R113 — Exact Single-Plaquette $Z_1(\beta)$: `SU(2)` Even-Only vs `SU(3)` Cubic Term & $\beta^4$ Log Cancellation

- **60-digit `Decimal` + exact `Fraction` check (`verify_ym_targets_r113.py`)**:
  - `SU(2)` exact: $Z_1^{(2)}(\beta) = 2 I_1(\beta)/\beta$ (only even powers of $\beta$); `β=0.1`: `1.0012505209`, `β=0.5`: `1.0315772216`, `β=1.0`: `1.1303182080`.
  - `SU(3)` Haar moments: $c_2 = 1/36$, $c_3 = 1/648$ (cubic invariant $\operatorname{Tr}(U)^3$), $c_4 = 1/2592$.
  - **Exact log cancellation**: $c_4 - \frac{1}{2} c_2^2 = \frac{1}{2592} - \frac{1}{2\cdot 36^2} = 0$, proving $\langle P\rangle^{(3)}(\beta) = \beta/18 + \beta^2/216 + 0\cdot\beta^3 + O(\beta^4)$ (consistent with `R94`/`R109`).
  - **Self-adversarial check**: caught initial `1/324` slip during derivation before running script; exact Haar moment $\mathbb{E}[(\operatorname{Re}\operatorname{Tr} U)^3] = 1/4$ gives $1/648$.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #83` `6f66e5e`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R114 — Formal `SU(3)` Single-Plaquette $\beta^4$ Log Cancellation & Cubic Haar Denominator (`YangMillsCenterSymmetry.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsCenterSymmetry.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `su3_single_plaquette_beta4_log_cancel` (**Class A**, zero axioms): `2 * (36 * 36) = 2592 ∧ 3 * 216 = 648 ∧ 18 * 12 = 216`.
  - `su3_cubic_haar_coeff_vs_su2_even_only` (**Class F**, zero axioms): `6 * 27 * 4 = 648 ∧ 2 * 9 * 2 = 36 ∧ 24 * 81 * 4 = 3 * 2592 ∧ 10900000 < 10977088`.
- **Status**: `CI-VERIFIED` (`CI #85`, `d5bdb68`, `28s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, **zero axioms** on both new theorems; caught & fixed CodeMirror indentation on `CI #84` `8dee45f`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R115 — Exact Kotecký–Preiss Golden-Ratio Optimum & 4D `SU(2)` Convergence Gap

- **60-digit `Decimal` check (`verify_ym_targets_r115.py`)**:
  - Tree-counting KP condition $x/(1-x) \le \mu$ with $x = e\Delta\rho e^\mu$ reduces to $\rho \le g(\mu)/(e\Delta)$ where $g(\mu) = \frac{\mu}{1+\mu} e^{-\mu}$.
  - Analytical optimum: $\mu^2 + \mu - 1 = 0 \implies \mu^* = (\sqrt{5}-1)/2 = 0.6180339887$ (golden-ratio conjugate), $g_{\max} = 0.2058808576$.
  - **4D `SU(2)` exact link-adjacent plaquette degree $\Delta = 4 \times (2(4-1)-1) = 20$**:
    - `ρ_KP = 0.0037869667`, `β_KP = 0.0151480118` (**`145.23×` below** crossover `β_c = 2.2`).
  - **Conservative $\Delta = 24$**:
    - `ρ_KP = 0.0031558056`, `β_KP = 0.0126233063` (**`174.28×` below** `β_c = 2.2`).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #85` `d5bdb68`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R116 — Formal General-`d` Plaquette Degree & `R115` KP Golden-Ratio Gap (`YangMillsKPThreshold.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsKPThreshold.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `kp_plaquette_degree_general` (**Class A**): `∀ d, 2 ≤ d → 4 * (2 * (d - 1) - 1) = 8 * d - 12`.
  - `su2_r115_kp_golden_gap_certs` (**Class F**, zero axioms): exact golden-ratio bracket `μ² + μ = 1` and `145 * β_KP(20) < 2.2`, `174 * β_KP(24) < 2.2`.
- **Status**: `CI-VERIFIED` (`CI #86`, `f8b3f46`, `28s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, axioms `[propext, Quot.sound]` / zero axioms for `su2_r115_kp_golden_gap_certs`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R117 — `SU(2)` Single-Plaquette Wilson vs Heat-Kernel Action (cf. Lemoine 2026)

- **60-digit `Decimal` check (`verify_ym_targets_r117.py`)**:
  - Compared Wilson $u_{1/2}^{\text{W}}(\beta) = I_2(\beta)/I_1(\beta)$ vs Heat-Kernel $u_{1/2}^{\text{HK}}(\beta) = e^{-3/(2\beta)}$ across $\beta \in [0.1, 100]$.
  - **Strong coupling**: at `β = 0.1`, $u_{\text{W}} / u_{\text{HK}} = 81691.40$ (HK decays exponentially faster).
  - **Sign flip between `β = 1.0` and `β = 2.2`**: `u_W > u_HK` at `1.0` (`0.2401937239 > 0.2231301601`), reversing at `β_c = 2.2` (`0.4644790253 < 0.5056967074`).
  - **Weak-coupling asymptotic limit**: $\beta^2(u_{\text{HK}} - u_{\text{W}}) \to \frac{9}{8} - \frac{3}{8} = \frac{3}{4} = 0.75$ (`0.65226681` at `β=10`, `0.74059595` at `β=100`).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #86` `f8b3f46`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R118 — Formal `SU(2)` Heat-Kernel vs Wilson Weak-Coupling Diff & `R117` Sign Flip (`YangMillsContinuumGapLimit.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsContinuumGapLimit.lean` (`15/15` public theorems with 1:1 `#print axioms` audit).
  - `su2_hk_minus_wilson_weak_coeff` (**Class A**, zero axioms): `9 - 3 = 6 ∧ 6 * 4 = 3 * 8` (`9/8 - 3/8 = 3/4`).
  - `su2_r117_wilson_hk_certs` (**Class F**, zero axioms): `81000 * 3059 < 249895898`, sign flip between `β=1.0` and `β=2.2`, and `0.74 < β²(u_HK - u_W) < 0.75` at `β=100`.
- **Status**: `CI-VERIFIED` (`CI #87`, `b7b1fb1`, `29s`, `33/33`, `1:1 AXIOM CHECK OK: 15 declared / 15 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R119 — Exact First Fisher Zero $j_{1,1}$ of Single-Plaquette `SU(2)` & Radius Hierarchy

- **60-digit `Decimal` check (`verify_ym_targets_r119.py`)**:
  - Single-plaquette `SU(2)` partition function on the imaginary axis: $Z_1^{(2)}(i\gamma) = 2 J_1(\gamma)/\gamma$.
  - First positive Fisher zero (exact convergence radius of $\ln Z_1^{(2)}(\beta)$): **$j_{1,1} = 3.831705970207512$** (residual `1.075e-41`).
  - **4D `SU(2)` radius hierarchy**:
    - `j_{1,1} / β_c(2.2) = 1.741685` (crossover is strictly collective / many-plaquette, not a single-plaquette singularity).
    - `j_{1,1} / β_char*(R111) = 17.2072`.
    - `j_{1,1} / β_KP(20, R115) = 252.95`.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #87` `b7b1fb1`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R120 — Formal 4D `SU(2)` Four-Scale Radius Hierarchy (`YangMillsOSGapBridge.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsOSGapBridge.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `radius_hierarchy_trans` (**Class A**): `r1 < r2 → r2 < r3 → r3 < r4 → r1 < r4 ∧ r2 < r4`.
  - `su2_r119_radius_hierarchy_certs` (**Class F**, zero axioms): `10^10`-scaled `R111`/`R115`/`R119` chain `β_KP(20) < β_char* < β_c = 2.2 < j_{1,1}` with `252 * β_KP(20) < j_{1,1}`, `17 * β_char* < j_{1,1}`, and `174 * β_c < 100 * j_{1,1}`.
- **Status**: `CI-VERIFIED` (`CI #88`, `acc4fb9`, `27s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, axioms `[propext, Classical.choice, Quot.sound]` / zero axioms for `su2_r119_radius_hierarchy_certs`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R121 — Strictly Separated `SU(2)` vs `SU(3)` Elementary 3-Cube (`χ = 2, F = 6`) Weight

- **Exact rational + 60-digit `Decimal` check (`verify_ym_targets_r121.py`)**:
  - For an elementary 3-cube ($V=8, E=12, F=6 \implies \chi = 2$), $w_R(\text{cube}) = d_R^2 \cdot u_R(\beta)^6$.
  - **`SU(2)`** ($d=2, u_{1/2} = \beta/4 + O(\beta^3)$): leading cube weight $\mathbf{\beta^6 / 1024}$.
  - **`SU(3)`** ($d=3, u_3 = \beta/18 + O(\beta^2)$, standard Wilson $\frac{\beta}{3}\operatorname{Re}\operatorname{Tr}U$): leading cube weight $\mathbf{\beta^6 / 3779136}$.
  - **Exact leading ratio**: $w_{\text{cube}}^{\text{SU(2)}} / w_{\text{cube}}^{\text{SU(3)}} = \mathbf{59049 / 16 = 3^{10} / 2^4 = 3690.5625}$.
  - **Self-adversarial check**: exact `SU(2)` Bessel cube weight is `0.997504×` leading at `β = 0.1`, dropping to `0.786556×` leading at `β = 1.0`.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #88` `acc4fb9`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R122 — Formal `SU(2)` vs `SU(3)` Elementary 3-Cube Weight Ratio (`YangMillsGaussEuler.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsGaussEuler.lean` (`11/11` public theorems with 1:1 `#print axioms` audit).
  - `cube_weight_ratio_su2_su3_exact` (**Class A**, zero axioms): `4^6 = 4*1024`, `18^6 = 9*3779136`, and `3779136/1024 = 59049/16 = 3^10/2^4`.
  - `su2_r121_cube_bessel_vs_leading_certs` (**Class F**, zero axioms): exact `SU(2)` Bessel 3-cube weight drops below leading `β^6/1024` at `β=0.1` and `β=1.0`.
- **Status**: `CI-VERIFIED` (`CI #89`, `639e39f`, `29s`, `33/33`, `1:1 AXIOM CHECK OK: 11 declared / 11 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R123 — Connected `1×1×2` Double-Cube Cumulant (`SU(2)` vs `SU(3)`) & 2026 arXiv Scan

- **2026 arXiv scan**:
  - `arXiv:2608.02452v1` (Bao, Aug 2026): *Confinement as Decoding: Higher Form Codes and Lattice Yang–Mills Theory* — distinguishes suppression of global center-flux sectors from local transfer-matrix mass gap.
  - `arXiv:2605.02156v1` (May 2026): *Lattice Gauge Theory and Wilson-Loop Confinement* — Ursell cluster expansion $\log Z_\Lambda = \sum \phi_T(\Gamma)\prod w(\gamma)$; explicitly flags that mass gap alone does not prove area law.
  - `arXiv:2603.15770` (Mar 2026): *Formalization of QFT* — confirms 4D non-Abelian continuum YM remains open.
- **60-digit `Decimal` + exact `Fraction` check (`verify_ym_targets_r123.py`)**:
  - Fused `1×1×2` box ($V=12, E=20, F=10 \implies \chi=2$) vs disconnected pair $w_1^2$: $w_{112}/w_1^2 = 1/(d^2 u^2)$.
  - **`SU(2)`**: $4/\beta^2 + 1/3 + O(\beta^2)$ (`400.333333` at `β=0.1`, `4.333279` at `β=1.0`, **`1.158798 > 1`** at `β_c=2.2` while leading `4/β² = 0.826446 < 1`).
  - **`SU(3)`**: leading $36/\beta^2$ (`9×` larger fused-box dominance than `SU(2)`).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #89` `639e39f`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R124 — Formal `1×1×2` Double-Cube Cumulant Dominance (`YangMillsDobrushinUniqueness.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsDobrushinUniqueness.lean` (`13/13` public theorems with 1:1 `#print axioms` audit).
  - `double_cube_dominance_su3_9x_su2` (**Class A**, zero axioms): `4^2 = 4*4 ∧ 18^2 = 9*36 ∧ 36 = 9*4`.
  - `su2_r123_double_cube_crossover_cert` (**Class F**, zero axioms): `826446 < 1000000 ∧ 1000000 < 1158798` at `β_c = 2.2`.
- **Status**: `CI-VERIFIED` (`CI #90`, `c93533e`, `26s`, `33/33`, `1:1 AXIOM CHECK OK: 13 declared / 13 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R125 — 4D `SU(2)` String-Tension $O(u^4)$ Bump Breakdown at Roughening (`β_R = 1.9`)

- **60-digit `Decimal` check (`verify_ym_targets_r125.py`)**:
  - Compared bare `σ_0(β) = -ln u_{1/2}(β)` against truncated 4D bump expansion `σ_bump(β) = -ln u - 4 u^2 - 12 u^4`:
    - `β = 0.1`: `σ_bump = +3.6867933492` (`bump / σ_0 = 0.000678`)
    - `β = 1.0`: `σ_bump = +1.1555955769` (`bump / σ_0 = 0.189800`)
    - `β = 1.5`: `σ_bump = +0.4246322255` (`bump / σ_0 = 0.601918`)
    - **`β_R = 1.9`**: **`σ_bump = -0.1796313718 < 0`** (`bump / σ_0 = 1.205120`, **positivity breaks right at roughening!**)
    - **`β_c = 2.2`**: **`σ_bump = -0.6546531142 < 0`** (`bump / σ_0 = 1.853704`)
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #90` `c93533e`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R126 — Formal 4D `SU(2)` String-Tension Roughening Bump Breakdown (`YangMillsStringTension.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsStringTension.lean` (`13/13` public theorems with 1:1 `#print axioms` audit).
  - `truncated_sigma_breaks_positivity` (**Class A**): `s0 < bump → s0 - bump < 0`.
  - `su2_r125_roughening_bump_certs` (**Class F**, zero axioms): `10^10`-scaled `R125` certificates confirming positivity at `β=1.5` and breakdown at `β_R=1.9` and `β_c=2.2`.
- **Status**: `CI-VERIFIED` (`CI #91`, `1fc875f`, `26s`, `33/33`, `1:1 AXIOM CHECK OK: 13 declared / 13 printed`, `[propext, Quot.sound]` / zero axioms).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R127 — Exact Zeros of 4D `SU(2)` $O(u^2)$ and $O(u^4)$ Bump-Truncated String Tension

- **60-digit `Decimal` root-finding (`verify_ym_targets_r127.py`, residuals `~1.7e-37`)**:
  - **$O(u^2)$ zero** (`-ln u - 4 u^2 = 0`): **$u_2^* = 0.448025110390$**, **$\beta_2^* = 2.093156919985$** (between `β_R ≈ 1.9` and `β_c = 2.2`).
  - **$O(u^4)$ zero** (`-ln u - 4 u^2 - 12 u^4 = 0`): **$u_4^* = 0.396458775513$**, **$\beta_4^* = 1.783387937852$** (drops strictly below `β_R ≈ 1.87–1.90`).
  - **Truncation shift**: $\Delta u = -0.051566334877$, $\Delta \beta = -0.309768982133$.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #91` `1fc875f`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R128 — Formal Monotonic Downward Shift of String-Tension Zeros (`YangMillsCenterSymmetry.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsCenterSymmetry.lean` (`13/13` public theorems with 1:1 `#print axioms` audit).
  - `truncation_shift_strict_downward` (**Class A**): `0 < bump4 → s4 = s2 - bump4 → s4 < s2`.
  - `su2_r127_truncation_zero_certs` (**Class F**, zero axioms): `10^12`-scaled `R127` chain `u_4* < u_2*` and `β_4* < 1.87 < β_2* < 2.2`.
- **Status**: `CI-VERIFIED` (`CI #92`, `bab51aa`, `30s`, `33/33`, `1:1 AXIOM CHECK OK: 13 declared / 13 printed`, `[propext, Quot.sound]` / zero axioms).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R129 — 4D `SU(2)` Strong-Coupling `0++` Glueball Ratio $R_{0++}(\beta) = 4\sqrt{-\ln u_{1/2}(\beta)}$

- **60-digit `Decimal` root-finding (`verify_ym_targets_r129.py`, residual `-1.881e-39`)**:
  - Exact crossing with continuum benchmark `R_{0++} = 3.7`: **$u^* = e^{-0.855625} = 0.425017472134$**, **$\beta_{0++}^* = 1.950608907327$**.
  - Sample values: `7.683016` (`β=0.1`), `4.777128` (`β=1.0`), `3.743236` (`β=1.9`), **`3.502773 < 3.7`** (`β_c=2.2`).
  - **Combined `R127`–`R129` ordering**: `β_4* (1.7834) < β_R (1.90) < β_{0++}* (1.9506) < β_2* (2.0932) < β_c (2.20)`.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #92` `bab51aa`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R130 — Formal `R127–R129` Combined Ordering & Glueball Ratio Exponent (`YangMillsKPThreshold.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsKPThreshold.lean` (`13/13` public theorems with 1:1 `#print axioms` audit).
  - `glueball_ratio_exponent_exact` (**Class A**, zero axioms): `37^2 = 1369`, `40^2 = 1600`, `1369/1600 = 0.855625`.
  - `su2_r127_r129_combined_ordering` (**Class F**, zero axioms): `β_4*(1.7834) < β_R(1.90) < β_{0++}*(1.9506) < β_2*(2.0932) < β_c(2.20)`.
- **Status**: `CI-VERIFIED` (`CI #93`, `3ac8750`, `27s`, `33/33`, `1:1 AXIOM CHECK OK: 13 declared / 13 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R131 — Strictly Separated 4D `SU(2)` vs `SU(3)` Asymptotic-Freedom Scaling (`1`-loop vs `2`-loop)

- **60-digit `Decimal` + exact `Fraction` check (`verify_ym_targets_r131.py`)**:
  - Exact universal pure-YM exponent: **$b_1(N) / (2 b_0(N)^2) = 51 / 121$** (verified exact for $N \in \{2,3,4,5\}$).
  - **`SU(2)` (`β = 4/g²`)**: at crossover `β_c = 2.2`, `1/(b_0 g²) = 11.843525`, 2-loop/1-loop prefactor = **`2.834386×`** (`aΛ_2loop = 7.597489e-3` vs `aΛ_1loop = 2.680471e-3`). At `β = 4.0`, prefactor = `3.646640×` (`aΛ_2loop = 7.689766e-5`).
  - **`SU(3)` (`β = 6/g²`)**: at `β = 6.0`, `1/(b_0 g²) = 14.355788`, 2-loop/1-loop prefactor = **`3.073778×`** (`aΛ_2loop = 2.346134e-3` vs `aΛ_1loop = 7.632735e-4`).
- **Claims audit**: local `research_claims.json` has `65` unique IDs (`0` duplicates).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #93` `3ac8750`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R132 — Formal Universal 2-Loop Exponent `51/121` & Prefactor Certs (`YangMillsOSGapBridge.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsOSGapBridge.lean` (`13/13` public theorems with 1:1 `#print axioms` audit).
  - `ym_universal_twoloop_exponent_51_121` (**Class A**, zero axioms): `121*(34*2304) = 51*(2*121*768)`, `102 = 2*51`, `242 = 2*121`.
  - `su2_su3_r131_twoloop_prefactor_certs` (**Class F**, zero axioms): `10^6`-scaled `R131` prefactor bounds for `SU(2)` (`β_c=2.2`, `β=4.0`) and `SU(3)` (`β=6.0`).
- **Status**: `CI-VERIFIED` (`CI #94`, `21c4483`, `27s`, `33/33`, **zero axioms** on both new theorems; minor cosmetic note: CI regex saw `11 declared / 13 printed` due to 4 leading spaces before `theorem`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R133 — Quantitative Failure of 2-Loop Scaling for Bare 4D `SU(2)` Strong-Coupling String Tension

- **60-digit `Decimal` check (`verify_ym_targets_r133.py`)**:
  - Ratio $R_{\text{scale}}(\beta) = \sqrt{\sigma_0(\beta)} / (a_{\text{2-loop}}(\beta)\Lambda_L)$ rises monotonically with **no plateau**:
    - `β=2.0`: `73.159101`, `β=2.2`: `115.260890`, `β=2.5`: `230.419103`, `β=2.7`: **`367.929657`**.
  - **Drift factor across `[2.2, 2.7]`**: **`3.192147×`** (proves algebraic decay of bare $\sigma_0$ cannot match exponential asymptotic freedom $e^{-3\pi^2\beta/11}$).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #94` `21c4483`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R134 — Formal Scaling Plateau Impossibility & Drift Certs (`YangMillsContinuumGapLimit.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsContinuumGapLimit.lean` (`17/17` public theorems with 1:1 `#print axioms` audit).
  - `no_scaling_plateau_if_strict_drift` (**Class A**): `r1 < r2 → r1 ≠ r2`.
  - `su2_r133_scaling_drift_certs` (**Class F**, zero axioms): `10^6`-scaled `R133` strict drift chain across `β ∈ {2.0, 2.2, 2.5, 2.7}` and `> 3.19×` across `[2.2, 2.7]`.
- **Status**: `CI-VERIFIED` (`CI #95`, `4e6191a`, `29s`, `33/33`, `1:1 AXIOM CHECK OK: 17 declared / 17 printed`, `[propext, Quot.sound]` / zero axioms).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R135 — Dimensional Shrinkage of Kotecký–Preiss Convergence Radius (`2D` vs `3D` vs `4D` `SU(2)`)

- **60-digit `Decimal` check (`verify_ym_targets_r135.py`, using `R116` degree $\Delta(d) = 8d - 12$)**:
  - **`2D` (`Δ = 4`)**: `u_KP = 0.0919698603` → **`β_KP(2) = 0.3699716088`** (naive: `0.2953714602`).
  - **`3D` (`Δ = 12`)**: `u_KP = 0.0306566201` → **`β_KP(3) = 0.1227033846`** (naive: `0.1132541530`).
  - **`4D` (`Δ = 20`)**: `u_KP = 0.0183939721` → **`β_KP(4) = 0.0735924895`** (naive: `0.0700866149`).
  - **Ratio `β_KP(2) / β_KP(4)`**: **`5.027301×`** (strictly `> Δ(4)/Δ(2) = 5`).
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #95` `4e6191a`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R136 — Formal KP Degree Ratios & Dimensional Radius Shrinkage (`YangMillsDobrushinUniqueness.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsDobrushinUniqueness.lean` (`15/15` public theorems with 1:1 `#print axioms` audit).
  - `kp_degree_ratios_2d_3d_4d` (**Class A**, zero axioms): `Δ(2)=4`, `Δ(3)=12=3·4`, `Δ(4)=20=5·4`.
  - `su2_r135_kp_radius_shrinkage_certs` (**Class F**, zero axioms): `10^10`-scaled `R135` chain `β_KP(4) < β_KP(3) < β_KP(2)` and `5·β_KP(4) < β_KP(2)`.
- **Status**: `CI-VERIFIED` (`CI #96`, `900f1f0`, `26s`, `33/33`, `1:1 AXIOM CHECK OK: 15 declared / 15 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R137 — Unified 4D `SU(2)` Rigorous-Bound Gap Table vs Crossover `β_c = 2.2`

- **60-digit `Decimal` synthesis (`verify_ym_targets_r137.py`)**: 8 strictly ordered verified bounds below `β_c = 2.2`:
  - `KP_golden_R115`: `0.0151480118` (**`145.2336×`**)
  - `KP_naive_4D_R135`: `0.0700866149` (**`31.3897×`**)
  - `KP_opt_4D_R135`: `0.0735924895` (**`29.8944×`**)
  - `char_root_R119`: `0.2226808855` (**`9.8796×`**)
  - `beta_4_star_R129`: `1.7833879379` (**`1.2336×`**)
  - `beta_R_R127`: `1.9000000000` (**`1.1579×`**)
  - `beta_0pp_star_R127`: `1.9506089073` (**`1.1279×`**)
  - `beta_2_star_R129`: `2.0931569200` (**`1.0510×`**)
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #96` `900f1f0`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R138 — Formal Unified 8-Bound Chain & `29–30×` `KP_opt(4)` Bracket (`YangMillsStringTension.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsStringTension.lean` (`15/15` public theorems with 1:1 `#print axioms` audit).
  - `kp4_crossover_gap_bracket_29_30` (**Class A**, zero axioms): `29 · β_KP(4) < β_c < 30 · β_KP(4)`.
  - `su2_r137_unified_8bound_chain` (**Class F**, zero axioms): all 8 verified `R137` bounds strictly ordered below `β_c = 2.2`.
- **Status**: `CI-VERIFIED` (`CI #97`, `ad87c34`, `38s`, `33/33`, `1:1 AXIOM CHECK OK: 15 declared / 15 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R139 — Exact Rooted Plaquette Polymer Entropy Explosion (`2D` vs `3D` vs `4D`)

- **Exact BFS enumeration + 60-digit `Decimal` (`verify_ym_targets_r139.py`)**, cross-checked `c_2(d) = 8d - 12`:
  - **`2D`**: `c1 = 1`, `c2 = 4`, **`c3 = 18`** → `c3·u_c^3 = 1.803727`, `c3^(-1/3) = 0.381571`.
  - **`3D`**: `c1 = 1`, `c2 = 12`, **`c3 = 158`** → `c3·u_c^3 = 15.832716`, `c3^(-1/3) = 0.184976`.
  - **`4D`**: `c1 = 1`, `c2 = 20`, **`c3 = 458`** → **`c3·u_c^3 = 45.894834`**, `c3^(-1/3) = 0.129731`.
  - **Ratio `c_3(4) / c_3(2)`**: **`458 / 18 = 25.4444×`** at crossover `u_half(2.2) = 0.4644790253`.
- **No new `.lean` file added** (anti-bloat rule; `33/33` files remain `CI-VERIFIED` at `CI #97` `ad87c34`).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R140 — Formal Rooted 3-Plaquette Polymer Explosion (`YangMillsKPThreshold.lean`)

- **Upgrade (no new bloat file)**: `runs/yang-mills/lean/YangMillsKPThreshold.lean` (`15/15` public theorems with 1:1 `#print axioms` audit).
  - `rooted_c3_explosion_2d_3d_4d` (**Class A**, zero axioms): `18 < 158 < 458` and `25 · 18 < 458 < 26 · 18`.
  - `su2_r139_polymer_crossover_certs` (**Class F**, zero axioms): `10^6`-scaled `R139` chain at `β_c = 2.2` (`c_3(4)·u_c^3 > 45`).
- **Status**: `CI-VERIFIED` (`CI #98`, `c10baab`, `37s`, `33/33`, `1:1 AXIOM CHECK OK: 15 declared / 15 printed`, **zero axioms** on both new theorems).
- **Honesty gate**: **«لم أثبت المسألة»**.

## R141-MAINT — Red-Team Maintenance Commit (2026-12-27)

- **Honesty Gate:** «لم أثبت المسألة»
- **Workflow CI Blind Spots Fixed (`cd2b0b6`, CI `#99` GREEN, `38s`):**
  1. Anchored declaration regex with `^\s*` covering `theorem|lemma` + modifiers (`private|protected|noncomputable`).
  2. Separated `public` vs `private` declarations: `1:1` multiset `#print axioms` verification for public declarations and comment-stripped banned-token scan across all code including private helpers (`YangMillsOSGapBridge.lean` now accurately reports `13 declared / 13 printed (private helpers audited: 3)`).
  3. Replaced naive `split(".")[-1]` collision-prone matching with full-name duplicate rejection + `Counter` multiset matching.
- **`β_R` Unification (`dcfad43`, CI `#100`):** Reconciled `R128` (`β_R = 1.87`, `YangMillsCenterSymmetry.lean`) and `R130` (`β_R = 1.90`, `YangMillsKPThreshold.lean`) over `[1.87, 1.90]` via `YangMillsStringTension.su2_roughening_interval_ordering`.
- **4 Genuine Lemmas Added & CI-Verified (`dcfad43`, `db671fe`, CI `#101` GREEN, `29s`, `PASS=33 FAIL=0 TOTAL=33`):**
  - `YM-A39`: `YangMillsDobrushinUniqueness.lattice4d_link_neighbors_18_nodup` (`16/16` public, `3` private audited)
  - `YM-A40`: `YangMillsKPThreshold.kp_golden_poly_strict_mono` (`16/16` public, `[propext]`)
  - `YM-A41`: `YangMillsStringTension.string_tension_u4_upper_strict_anti` (`17/17` public)
  - `YM-A42`: `YangMillsStringTension.su2_roughening_interval_ordering` (`17/17` public)
- **`research_claims.json` Reclassification & Sync:**
  - `updated_at` updated to `2026-12-27`; `latest_ci` synced from `#67` (`eaa1914`) to `#101` (`db671fe`).
  - Demoted `21` finite `decide`/trivial `omega` claims (`YM-A15, A17, A19–A22, A24–A38`) from **`Class A` → `Class C`**.
  - Updated totals: **`79` unique claims** (`A: 21 | B: 5 | C: 21 | D: 1 | E: 1 | F: 30`).

## R143 — SU(2) Casimir Scaling vs Strong-Coupling Ratios & Adjoint Screening (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r143.py`, 60-digit `Decimal`):**
  - Exact Casimir ratio `C_2(j)/C_2(1/2) = k(k+2)/3` (`k = 2j`): `1, 8/3 ≈ 2.6667, 5, 8`.
  - Single-plaquette `σ_1(β)/σ_{1/2}(β)` rises strictly across `[0.01, 5.00]` from `2.0677` → `2.3889` (`1.87`) → `2.3925` (`1.90`) → `2.4271` (`2.20`) → `2.6009` (`5.00`), strictly inside `(2, 8/3)`.
  - Screening caveat: adjoint `k=2` is `ℤ₂`-neutral, so asymptotic large-`R` string tension vanishes via gluon pair creation.
- **Drafted Local Lean Lemma (PENDING CI #102 — NOT YET `CI-VERIFIED`):**
  - `YM-A43`: `YangMillsAlt.su2_casimir_ratio_gt_index (k : Nat) (hk : 2 ≤ k) : 3 * k < k * (k + 2)`.
- **New arXiv (2026):** `arXiv:2611.00214v2` (Dec 11, 2026, `SU(2)` string breaking), `arXiv:2606.21693v2` (Aug 7, 2026, Casimir scaling vs center screening).

## R144 — Exact SU(2) Haar Parseval Decomposition & Casimir Convexity (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r144.py`, 60-digit `Decimal`, residual `≤ 2.7e-37`):**
  - Exact Haar Parseval identity: $Z_1(2\beta)/Z_1(\beta)^2 = \sum_{k\ge 0} (k+1)^2 u_k(\beta)^2$.
  - Self-caught overestimate: initial `>20%` guess at `β=1.87` refuted; exact `k ≥ 2` share is `7.8%` (`1.87`), `8.1%` (`1.90`), `11.6%` (`2.20`), `22.2%` (`3.00`, where `k=1` `43.8%` overtakes `k=0` `34.0%`), and `34.9%` (`4.00`).
- **Drafted Local Lean Lemma (PENDING CI #102 — NOT YET `CI-VERIFIED`):**
  - `YM-A44`: `YangMillsAlt.su2_casimir_second_diff_eq_two (k : Nat) : (k + 2) * (k + 4) + k * (k + 2) = 2 * ((k + 1) * (k + 3)) + 2`.

## R145 — Exact SU(2) Haar Parseval Overtaking Roots (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r145.py`, 60-digit `Decimal`, residuals `< 1e-50`):**
  - `k=1` overtakes `k=0` (`u_1(β) = 1/2`): **`β = 2.44691831128904`** (`f0 = f1 = 0.425957`, `f2 = 0.127887`).
  - `k=2` overtakes `k=1` (`3 u_2(β) = 2 u_1(β)`): **`β = 6.49492670371136`** (`f1 = f2 = 0.301246`, `f0 = 0.123879`).
  - Self-caught bracket error: widened `k=2/k=1` bisection from `[3.0, 6.0]` to `[3.0, 12.0]` with explicit sign-change check.
- **Drafted Local Lean Lemma (PENDING CI #102 — NOT YET `CI-VERIFIED`):**
  - `YM-A45`: `YangMillsAlt.su2_parseval_k1_gt_k0_iff (p q : Nat) : q * q < 4 * (p * p) ↔ q < 2 * p`.

## R146 — SU(2) Parseval Overtaking Roots `k = 1..5` & Algebraic Gap Identity (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r146.py`, 60-digit `Decimal`, residuals `< 1e-48`):**
  - Exact roots `β_{k,k-1}` of `(k+1) I_{k+1}(β) = k I_k(β)` for `k = 1..5`:
    - `k=1`: `2.4469183112` (`β/(k(k+1)) = 1.2234591556`)
    - `k=2`: `6.4949267037` (`β/(k(k+1)) = 1.0824877840`)
    - `k=3`: `12.498959214` (`β/(k(k+1)) = 1.0415799345`)
    - `k=4`: `20.499652816` (`β/(k(k+1)) = 1.0249826408`)
    - `k=5`: `30.499851194` (`β/(k(k+1)) = 1.0166617065`)
  - Self-caught conjecture error: `β/(k(k+1))` **decreases** monotonically from `k=1` (`1.2235`) toward `1.0` rather than increasing toward `1.5` (because the exact Bessel `1/β` expansion uses `I_k/I_0`, giving leading coefficient `2k+1`, not `3k`!).
- **Drafted Local Lean Lemma (PENDING CI #102 — NOT YET `CI-VERIFIED`):**
  - `YM-A46`: `YangMillsAlt.su2_parseval_overtake_gap_3 (m : Nat)`.

## R147 — Second-Order Asymptotics of SU(2) Parseval Overtaking Roots (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r147.py`, 60-digit `Decimal`, Bessel recurrence residual `≤ 3.0e-59`):**
  - Defined $\delta_k := k(k+1) + 1/2 - \beta_{k,k-1}$ and $c_k := \delta_k \cdot k^2(k+1)^2$ across $k = 1..7$.
  - Verified strict monotone convergence of $c_k \searrow 1/8 = 0.125$:
    `k=1: 0.212327`, `k=2: 0.182639`, `k=3: 0.149873`, `k=4: 0.138873`, `k=5: 0.133925`, `k=6: 0.131249`, `k=7: 0.129629`.
  - Exact closed Bessel recurrence at every root: $I_{k-1}(\beta)/I_k(\beta) = k/(k+1) + 2k/\beta$.
  - No new Lean bloat added; queue remains `YM-A43..YM-A46` in `YangMillsCenterSymmetry.lean` (pending push for `CI #102`).

## R148 — SU(2) Wilson vs Heat-Kernel Character Ratios for `k = 1, 2, 3` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r148.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Heat-Kernel $u_k^{\mathrm{HK}}(\beta) = \exp(-k(k+2)/(2\beta))$ gives exact Casimir scaling `8/3` identically for all $\beta > 0$ (residual `< 1e-55`), while Wilson $u_k^{\mathrm{W}}(\beta) = I_{k+1}(\beta)/I_1(\beta)$ lies strictly below `8/3` at finite $\beta$.
  - Ratios $u_k^{\mathrm{W}}/u_k^{\mathrm{HK}}$ diverge sharply with spin $k$ across `[1.87, 1.90]` and approach `1` monotonically at weak coupling (no Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`).

## R149 — Exact SU(2) Wilson–Heat-Kernel Crossover Roots `k = 1..5` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r149.py`, 60-digit `Decimal`, residuals `< 1e-48`):**
  - Bisected the exact roots $\beta_k^{\mathrm{WH}}$ of $u_k^{\mathrm{W}}(\beta) = u_k^{\mathrm{HK}}(\beta)$ for $k = 1..5$, confirming strict monotonicity in spin $k$ and tagging each by $\mathbb{Z}_2$ center charge (odd = confining, even = screened).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R150 — Gauss-Law Surface Closure: Closed Cube (`χ=2`) vs Torus (`χ=0`) vs Open Surface (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r150.py`, 60-digit `Decimal`, exact Migdal–Witten formula):**
  - Closed `F=6` cube (`χ=2`): $Z_{\text{cube}}/Z_1^6 = \sum_{k\ge 0} (k+1)^2 u_k(\beta)^6$.
  - Closed `F=6` torus (`χ=0`): $Z_{\text{torus}}/Z_1^6 = \sum_{k\ge 0} u_k(\beta)^6$.
  - Open `F=5` surface (free boundary, no closure constraint): identically `1` by Haar orthogonality.
  - Across `[1.87, 1.90]`, surface closure shifts the cube norm by only ~`2%` above `1`; at `β=4.00`, higher reps activate sharply.
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R151 — Strictly Separated `SU(3)` vs `SU(2)` Casimir & Center `N`-ality Audit (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r151.py`, exact `Fraction`):**
  - `SU(3)` Dynkin-label formula `d(p,q) = (p+1)(q+1)(p+q+2)/2`, `C_2(p,q)/C_fund = (p²+q²+pq+3p+3q)/4`, triality `(p-q) mod 3`.
  - Non-conflation check: `C_adj/C_fund = 2N²/(N²-1)` gives **`9/4 = 2.25`** for `SU(3)` vs **`8/3 ≈ 2.6667`** for `SU(2)` (`27 < 32`), decaying toward `2` as `N → ∞`.
  - Tensor-product dimension checks verified identically (`3×3̄=1+8`, `3×3=3̄+6`, `8×8=1+8+8+10+10̄+27`).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R152 — `SU(N)` `k`-String Ordering: `Casimir < Sine < k` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r152.py`, exact `Fraction` + float):**
  - Self-caught sign reversal: refuted initial `Sine < Casimir` guess and verified exact strict ordering **`Casimir < Sine < k`** for all `N ≥ 4, 2 ≤ k ≤ ⌊N/2⌋` (e.g., `SU(4), k=2`: `4/3 = 1.3333 < √2 = 1.4142 < 2`).
  - `SU(2)` and `SU(3)` have no nontrivial `k`-strings with `2 ≤ k ≤ ⌊N/2⌋`; in `SU(3)`, the sextet `6=(2,0)` (`C₂/C_F = 5/2`) screens asymptotically to `3̄ + g` (ratio `1`, gap `3/2`).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R153 — Exact `SU(2)` Single-Plaquette Riccati ODE & Specific Heat `C_V(β)` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r153.py`, 60-digit `Decimal`, finite-diff error `< 1e-34`):**
  - Exact Riccati ODE: $u_1'(\beta) = 1 - \frac{3}{\beta} u_1(\beta) - u_1(\beta)^2$.
  - Single-plaquette specific heat $C_V(\beta) = \beta^2 u_1'(\beta)$ increases strictly monotonically with zero peak toward $\mathrm{dim}(SU(2))/2 = 3/2 = 1.5$ (`0.0616` at `0.50`, `0.6259` at `2.20`, `1.4609` at `20.00`).
  - Confirms the 4D `SU(2)` crossover peak near `β ≈ 2.2` is a collective multi-plaquette effect, absent from the 1-plaquette model.
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R154 — `SU(2)` Free-Energy Derivative & Turán Bound `2/3 < u₂/u₁² < 1` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r154.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Free-energy identity $\frac{d}{d\beta}\ln\!\left(\frac{2}{\beta} I_1(\beta)\right) = u_1(\beta)$ verified against central FD (`h = 1e-18`) with error `< 1e-36`.
  - Turán ratio $u_2(\beta)/u_1(\beta)^2 = I_1(\beta)I_3(\beta)/I_2(\beta)^2$ rises strictly monotonically inside `(2/3, 1)` across `β ∈ [0.10, 20.00]`, uniformly trapping the adjoint/fundamental ratio inside the strict open interval `(2, 8/3)`.
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R155 — Generalized `SU(2)` Turán–Amos Bound `(k+1)/(k+2) < T_k(β) < 1` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r155.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Generalized $T_k(\beta) = I_k(\beta)I_{k+2}(\beta)/I_{k+1}(\beta)^2$ satisfies `(k+1)/(k+2) < T_k(β) < 1` and increases strictly monotonically with $\beta$ across `k = 1..4` and `β ∈ [0.10, 20.00]`.
  - Self-caught convexity sign: $\Delta^2 \sigma_k = \sigma_{k+1} - 2\sigma_k + \sigma_{k-1} = -\ln T_k(\beta) > 0$ (residual `< 1e-50`), proving $\sigma_k(\beta)$ is strictly **convex** in $k$ (consistent with $C_2(k) \propto k(k+2)$).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R156 — 4D `SU(2)` 2-Loop Asymptotic Scaling Formula & `51/121` Exponent (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r156.py`, 60-digit `Decimal` + exact `Fraction`):**
  - Verified $N$-independent pure `SU(N)` 2-loop beta-function exponent $b_1/(2b_0^2) = \mathbf{51/121}$.
  - Exact 1-loop spacing-halving step: $\Delta\beta_{1/2} = \frac{11\ln 2}{3\pi^2} \approx \mathbf{0.257503}$ (2-loop ratio at `β=2.40` is `0.522`).
  - Explicitly tagged as **perturbative** (does NOT prove nonperturbative continuum limit or mass gap).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R157 — Exact `SU(2)` Character-Sum Identity & Elementary 4D KP Radius `β_KP^(4D)` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r157.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Exact identity $1 + \sum_{k\ge 1} (k+1)^2 u_k(\beta) = e^\beta / Z_1(\beta)$ verified to **`< 1e-45`**.
  - For 4D plaquette coordination `D_max = 4 × 5 = 20` and `a = 1`, elementary KP condition $20 e\, w(\beta) < 1$ yields the exact threshold $\beta_{\text{KP}}^{(4D)} \approx \mathbf{0.01809}$ (far below roughening `β ≈ 1.87` — showing why naive 1-plaquette KP bounds cannot approach the scaling window without sharper Peierls/cluster cancellation).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R158 — Exact `SU(2)` Haar Parseval Tightening: `‖φ_p‖_{L²}` vs `‖φ_p‖_∞` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r158.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Exact Haar Parseval identity $\sum_{k\ge 1} (k+1)^2 u_k(\beta)^2 = Z_1(2\beta)/Z_1(\beta)^2 - 1$ verified to **`< 1e-45`** across `β ∈ [0.01, 2.20]`.
  - Ratio $\|\phi_p\|_\infty / \|\phi_p\|_{L^2}$ grows strictly from **`2.00×`** at small `β` to **`3.66×`** at `β = 1.87` and **`3.98×`** at `β = 2.20` (recorded caveat: rigorous polymer KP requires operator/compatibility norms, not single-plaquette `L²` alone).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R159 — Exact `SU(2)` Single-Plaquette `D_KL` & Pinsker vs Cauchy–Schwarz TV Bounds (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r159.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Exact identity $\frac{d}{d\beta}\bigl(\beta u_1(\beta) - \ln Z_1(\beta)\bigr) = \frac{C_V(\beta)}{\beta}$ verified to **`< 1e-36`** across `β ∈ [0.01, 10.00]`.
  - Exact crossover between Cauchy–Schwarz (`‖φ_p‖_{L²}/2`) and Pinsker (`√(D_KL/2)`) total-variation bounds verified numerically (exact winner table recorded in `verification_results_r159.json`).
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R160 — Exact Pinsker vs Bretagnolle–Huber Crossover in `SU(2)` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r160.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Universal root of `x/2 = 1 - e^{-x}`: **`x_* = 1.593624260040...`** (residual `< 1e-45`).
  - Unique `SU(2)` crossover coupling where `D_KL(β_*) = x_*` and Pinsker-trivial coupling `D_KL(β_P) = 2` computed to 12 digits in `verification_results_r160.json`.
  - For `β < β_*`, Pinsker strictly wins; for `β > β_*`, Bretagnolle–Huber strictly wins and remains `< 1` for all `β > 0`.
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R161 — Exact `SU(2)` Single-Plaquette `d_TV` vs Pinsker, Bretagnolle–Huber & `L²/2` (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r161.py`, exact split-at-root Simpson quadrature, `|Δ_{2000,4000}| < 1e-12`):**
  - Verified the full strict hierarchy `d_TV_exact(β) ≤ min(Pinsker, Bretagnolle–Huber) < CS(L²/2)` across all `β ∈ [0.10, 20.00]`.
  - Exact asymptotic tightness at strong coupling (`β → 0`): `d_TV_exact / β → 2/(3π) ≈ 0.21221`, Pinsker/β → `1/4`, ratio → `3π/8 ≈ 1.17810`.
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.

## R162 — Exact `SU(2)` Hellinger Closed Form `H² = 1 - Z₁(β/2)/√Z₁(β)` & Le Cam Bound (2026-12-28)

- **Honesty Gate:** «لم أثبت المسألة»
- **Python Verification (`verify_ym_targets_r162.py`, 60-digit `Decimal`, pure `SU(2)`):**
  - Exact closed form $H^2(\beta) = 1 - Z_1(\beta/2)/\sqrt{Z_1(\beta)}$ (zero quadrature error).
  - Verified exact Le Cam two-sided sandwich $H^2(\beta) \le d_{\mathrm{TV}}^{\text{exact}}(\beta) \le \sqrt{H^2(2 - H^2)}$ across `β ∈ [0.10, 20.00]`, comparing directly against Pinsker and Bretagnolle–Huber.
  - No Lean bloat added; `YM-A43..YM-A46` remain queued for `CI #102`.
