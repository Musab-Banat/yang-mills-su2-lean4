# Yang-Mills & Mass Gap (4D Lattice `SU(2)` R2 Audit)

> **بوابة الصدق (حرفيًا):** **لم أثبت المسألة.**
> مسألة وجود نظرية يانغ–ميلز الكمومية في $\mathbb{R}^4$ مع فجوة كتلة $\Delta > 0$ (مسألة الألفية، Jaffe–Witten 2000) لا تزال مفتوحة رياضيًا.

- **`run_id`**: `ym-su2-20261221-r2`
- **`branch`**: `exp/yang-mills`
- **`self_caught_errors_count`**: `7`
- **أقوى النتائج الموثوقة:**
  1. إيجابية انعكاس Osterwalder–Seiler (1978) لفعل ويلسون الشبكي لزمرة $SU(2)$ على أي شبكة إقليدية منتهية $\Lambda \subset a\mathbb{Z}^4$ ولكل $\beta > 0$ (مصفوفة غرام $4\times 4$ كثيفة عند $\beta=2.3$: معيار خارج القطر `3.5736`، أدنى قيمة ذاتية `0.016176 > 0`).
  2. معيار Kotecký–Preiss (1986) مع وزن التناقص $d(\gamma)=\mu|\gamma|$ وحد الذيل التحليلي (`4.669e-80`) عند $\beta = 0.0025$: $\mu_{\mathrm{cert}} = 0.76259$ لكل بلاكيت، وحد سفلي صارم $\Delta_{\mathrm{lat}}(0.0025) \ge 3.05036 > 0$ (عند $a=1$ ثابت، دون امتداد للحد المستمر $\beta\to\infty, a\to 0$).
- **ملفات Lean `4.36.0` (`runs/yang-mills/lean/*.lean`، `33/33` مُتحقَّق منها):** **`237`** نظرية/ليما عامة مطابَقة `1:1` مع `#print axioms` (`{propext, Classical.choice, Quot.sound}` فقط) و**`47`** دالة مساعدة خاصة مفحوصة ضد الرموز المحظورة (`0 sorry`، `0 native_decide`، `0 bv_decide`، `0 axiom`) — آخر تشغيل أخضر `CI #103`، ومُعاد التحقق محليًا في `2027-01-01`. للتفاصيل راجع `LEMMAS_VERIFIED.md` و`research_claims.json` (`83` ادّعاء عند `R162`)، وشغّل `python3 runs/yang-mills/pre_push_audit.py --run-lean`.
