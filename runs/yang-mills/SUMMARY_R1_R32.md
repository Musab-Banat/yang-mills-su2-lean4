# المرجع التراكمي الشامل للجولات R1–R32 (`runs/yang-mills/`)

**بوابة الصدق (حرفيًا):**
> **لم أثبت المسألة.**
مسألة وجود نظرية يانغ–ميلز الكمومية وفجوة الكتلة ($\Delta > 0$) في $\mathbb{R}^4$ (Jaffe–Witten 2000) لا تزال مفتوحة رياضيًا. جميع الحدود المصدّقة أدناه محصورة بتباعد شبكي ثابت $a = 1$ في نطاق الاقتران القوي.

## 1. حالة حزمة `Lean 4.36.0` على GitHub (`Musab-Banat/yang-mills-su2-lean4`, `exp/yang-mills`)
- **مؤكد `GREEN` (`8/8` ملفات عبر `CI #2`–`#7`، آخر إيداع مؤكد `593e60b`، `CI #7` run `51044382208`):**
  1. `YangMillsTargets.lean` (`CI #2`, `6074fda`)
  2. `YangMillsRound11Bounds.lean` v2 (`CI #4`, `7687059`)
  3. `YangMillsUnifiedNorm.lean` (`CI #4`, `7687059`)
  4. `YangMillsStringTension.lean` (`CI #5`, `3bf8e9e`)
  5. `YangMillsCreutzRatio.lean` (`CI #6`, `6dac1ba`)
  6. `YangMillsCreutzBulk.lean` (`CI #7`, `ee6437f`)
  7. `YangMillsUniformThreshold.lean` (`CI #7`, `ee6437f`)
  8. `YangMillsGaussDegree.lean` (`CI #7`, `ee6437f`)
- **ملف Lean التاسع المعلّق (`PENDING_CI8`):**
  9. `YangMillsFreeEnergyBounds.lean` (R31 — 5 مبرهنات نظيفة لمعامل $-\beta^4/384$ ومشتقاته وموجبية التباين وأسّ الحلقتين `51/121`).

## 2. خلاصة الأرقام المرجعية المصدّقة عند $a = 1$ (`R1 -> R32`)

| المقياس المصدّق | $SU(2)$ | $SU(3)$ | $SU(4)$ | $SU(6)$ | الجولة |
| :--- | :--- | :--- | :--- | :--- | :--- |
| **$\beta_{\mathrm{FP}}^{\mathrm{I,Gauss}}$ (`Norm I, attach = 9`)** | **`0.011587`** | **`0.011461`** | — | — | R22 |
| **$\beta_{\mathrm{unif}}$ المنتظم (`R16 -> R19 -> R23`)** | **`0.010081`** (`2.22×`) | **`0.010116`** (`3.30×`) | — | — | R23 |
| **$\rho^{\mathrm{I}}/\beta$ (Mezzadri MC, $\beta=0.04$)** | `0.9942` | `0.9985` | `1.0065` | `1.0020` | R26 |
| **$\mathrm{Var}(\mathrm{Re}\,\mathrm{Tr}\,U)$ (Haar)** | `0.9943` (`1.0`) | `0.4976` (`0.5`) | `0.5032` (`0.5`) | `0.5009` (`0.5`) | R26 |
| **العزم التكعيبي $\mathbb{E}[X_3^3]$** | `0` (تناظر $-I$) | **`1/108`** (`0.00909` MC) | — | — | R32 |
| **فجوة الاقتران حتى العبور 4D** | **`194.2×`** (`2.25`) | **`488.6×`** (`5.60`) | — | — | R27 |

## 3. متسلسلة الطاقة الحرة وتباين البلاكيت (تحقق SymPy + MC)
- **`SU(2)` (R28–R29):** $\ln c_0(\beta) = \frac{\beta^2}{8} - \frac{\beta^4}{384} + \frac{\beta^6}{9216}$ (خطأ `1.53e-17` عند $\beta=0.04$)؛ $\mathrm{Var}(\frac{1}{2}\mathrm{Tr} U_p) = \frac{1}{4} - \frac{\beta^2}{32} + \frac{5\beta^4}{1536}$.
- **`SU(3)` (R32):** $\ln c_0^{SU(3)}(\beta) = \frac{\beta^2}{36} + \frac{\beta^3}{648} + O(\beta^4)$؛ $\mathrm{Var}_\beta(X_3) = \frac{1}{18} + \frac{\beta}{108} + O(\beta^2)$ (تزايد خطي بسبب المفرد التكعيبي!).

## 4. الأخطاء المكتشفة ذاتيًا (`self_caught_errors_count = 13`)
- **R1–R11 (`11` خطأ):** دائرية OS، ذيل بيسل، `n_min=6`، `(1-q)`، فصل `SU(3)` عن `SU(2)`، وتوحيد المعيارين (`3:2`).
- **R20 (`#12`):** رفض جذر تافه منحلّ في $L = (1+uL^3)^5 - 1$ (الإبقاء على $c_{20} = 50.2821$).
- **R28 (`#13`):** تصحيح معامل الطاقة الحرة لـ $SU(2)$ من $-\beta^4/192$ إلى **`-\beta^4/384`** (وتثبيته في `YangMillsFreeEnergyBounds.lean`).

## 5. مراجع `arXiv` المحدّثة (2026)
- `arXiv:2612.00046v1` `[math-ph]` (Dybalski, 27 Nov 2026)
- `arXiv:2606.28945v2` `[math-ph]` (9 Aug 2026 — heat-kernel master field)
- `arXiv:2503.15539v3` `[physics.gen-ph]` (Gauvin, 14 Sep 2026 — $b/a \le 1/648$ finite-volume gap)
- `arXiv:2608.02452v1` `[hep-th]` (3 Aug 2026 — higher form codes)
