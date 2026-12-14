# AI Product Engineering — Knowledge Base

- **موضوع:** AI Product Engineering / Agentic AI
- **تاریخ:** 2026-12-14
- **منبع:** جمع‌بندی گفتگوها + منابع رسمی (بخش ۱۶)

## فهرست

1. [هدف و نحوه استفاده](#۱-هدف-و-نحوه-استفاده)
2. [مبانی LLM](#۲-مبانی-llm)
3. [Agent چیست؟ Workflow در برابر Agent](#۳-agent-چیست-workflow-در-برابر-agent)
4. [الگوهای طراحی Agentic](#۴-الگوهای-طراحی-agentic)
5. [Prompt Engineering و Context Engineering](#۵-prompt-engineering-و-context-engineering)
6. [API، Tool Calling و MCP](#۶-api-tool-calling-و-mcp)
7. [Memory، State و Orchestration](#۷-memory-state-و-orchestration)
8. [Single-Agent و Multi-Agent](#۸-single-agent-و-multi-agent)
9. [Agent Harness Engineering](#۹-agent-harness-engineering)
10. [Evaluation، Testing و Observability](#۱۰-evaluation-testing-و-observability)
11. [Security، Guardrails و Reliability](#۱۱-security-guardrails-و-reliability)
12. [AI Product Discovery و AI-Native UX](#۱۲-ai-product-discovery-و-ai-native-ux)
13. [AI Economics](#۱۳-ai-economics)
14. [مراحل کامل ساخت یک Agent](#۱۴-مراحل-کامل-ساخت-یک-agent)
15. [چارچوب Agile برای استارتاپ AI](#۱۵-چارچوب-agile-برای-استارتاپ-ai)
16. [منابع آموزشی](#۱۶-منابع-آموزشی)
17. [نقشه راه ۴ هفته اول](#۱۷-نقشه-راه-۴-هفته-اول)
18. [مسیر ۶ ماهه تا Senior AI Product Builder](#۱۸-مسیر-۶-ماهه-تا-senior-ai-product-builder)
19. [چک‌لیست مهارت‌ها](#۱۹-چکلیست-مهارتها)
20. [واژه‌نامه](#۲۰-واژهنامه)

---

## ۱. هدف و نحوه استفاده

هدف: رسیدن از «کسی که با LLM کار کرده» به **AI Product Builder** که می‌تواند یک محصول مبتنی بر Agent را کشف، طراحی، بسازد، ارزیابی کند، امن کند و با هزینه معقول به تولید ببرد.

سه اصل که کل این سند بر آن‌ها بنا شده:

1. **ساده شروع کن.** اول یک فراخوانی LLM، بعد Workflow، و فقط وقتی لازم شد Agent.
2. **Evaluation از روز اول.** بدون مجموعه تست، هر تغییر Prompt یک حدس است.
3. **محصول واقعی هم‌زمان با یادگیری.** منابع بخش ۱۶ کتابخانه مرجع‌اند، نه پیش‌نیاز شروع.

نحوه استفاده: هر بخش یک «نکات اصلی» دارد و در انتها یک تمرین. پیشرفت را در [بخش ۱۹](#۱۹-چکلیست-مهارتها) تیک بزنید.

---

## ۲. مبانی LLM

### نکات اصلی

- **Token:** واحد ورودی و خروجی مدل (تقریباً بخشی از یک کلمه). هزینه، سرعت و محدودیت حافظه همه بر حسب Token است. متن فارسی معمولاً Token بیشتری از معادل انگلیسی مصرف می‌کند.
- **Context Window:** حداکثر Token که مدل در یک فراخوانی می‌بیند (ورودی + خروجی). مدل خارج از آن چیزی «به یاد» ندارد.
- **Stateless بودن:** هر فراخوانی API مستقل است. «حافظه» گفتگو یعنی اینکه شما تاریخچه را دوباره می‌فرستید.
- **Sampling:** پارامترهایی مثل `temperature` تنوع خروجی را کنترل می‌کنند. برای کارهای قطعی (استخراج داده، طبقه‌بندی) پایین، برای ایده‌پردازی بالاتر.
- **Pre-training → Post-training:** مدل اول با پیش‌بینی Token بعدی روی داده عظیم آموزش می‌بیند، بعد با Instruction Tuning و RLHF به دستیار تبدیل می‌شود.
- **Hallucination:** مدل با اطمینان چیزی غلط می‌گوید. راه کاهش: دادن منبع در Context (RAG)، اجازه گفتن «نمی‌دانم»، و ارزیابی.
- **Reasoning / Extended Thinking:** مدل‌های جدید قبل از پاسخ «فکر» می‌کنند؛ کیفیت در مسائل چندمرحله‌ای بالاتر، اما هزینه و تأخیر بیشتر.
- **Structured Output:** گرفتن خروجی JSON مطابق یک Schema؛ پایه اتصال LLM به کد.
- **Embeddings:** تبدیل متن به بردار برای جستجوی معنایی؛ پایه RAG.

### تمرین

یک اسکریپت بنویسید که یک متن را با سه `temperature` متفاوت خلاصه کند و تعداد Token ورودی و خروجی را چاپ کند.

---

## ۳. Agent چیست؟ Workflow در برابر Agent

| | Workflow | Agent |
|---|---|---|
| مسیر اجرا | توسط کد از قبل تعیین شده | توسط LLM در لحظه تصمیم گرفته می‌شود |
| پیش‌بینی‌پذیری | بالا | پایین‌تر |
| هزینه و تأخیر | کمتر | بیشتر |
| مناسب برای | کارهای با مراحل مشخص | مسائل باز با مراحل نامعلوم |

**تعریف کاربردی:** Agent یعنی LLM در یک حلقه، که ابزار صدا می‌زند، نتیجه را می‌بیند و تصمیم می‌گیرد قدم بعدی چیست، تا وقتی کار تمام شود یا به سقف برسد.

```mermaid
flowchart LR
    U[درخواست کاربر] --> L[LLM]
    L -->|Tool Call| T[ابزار / API]
    T -->|نتیجه| L
    L -->|پاسخ نهایی| R[کاربر]
```

### قانون طلایی

اول ساده‌ترین راه‌حل را بسازید. اگر یک Prompt با RAG کافی است، Agent نسازید. پیچیدگی را فقط وقتی اضافه کنید که Evaluation نشان دهد لازم است.

### حلقه پایه Agent (مستقل از فراهم‌کننده)

```python
MAX_STEPS = 10

def run_agent(task: str, tools: dict, call_llm) -> str:
    messages = [{"role": "user", "content": task}]
    for _ in range(MAX_STEPS):
        reply = call_llm(messages, tools=list(tools))      # LLM تصمیم می‌گیرد
        messages.append(reply.as_message())
        if not reply.tool_calls:                             # کار تمام شد
            return reply.text
        for call in reply.tool_calls:                        # اجرای ابزارها
            try:
                result = tools[call.name](**call.arguments)
            except Exception as e:                           # خطا را به مدل برگردان
                result = f"ERROR: {e}"
            messages.append({"role": "tool", "id": call.id, "content": str(result)})
    return "به سقف مراحل رسیدم؛ نیاز به بررسی انسانی."
```

نکته: سقف مراحل، برگرداندن خطا به مدل، و ثبت همه پیام‌ها (برای Tracing) از روز اول لازم است.

---

## ۴. الگوهای طراحی Agentic

### الگوهای Workflow

| الگو | شرح | مثال |
|---|---|---|
| **Prompt Chaining** | خروجی هر مرحله ورودی مرحله بعد، با بررسی بین مراحل | طرح کلی ← بررسی ← نوشتن متن |
| **Routing** | طبقه‌بندی ورودی و فرستادن به مسیر مناسب | سؤال فنی ← مدل قوی؛ سؤال ساده ← مدل ارزان |
| **Parallelization** | اجرای موازی چند زیرکار یا چند رأی | بررسی امنیتی + بررسی کیفیت هم‌زمان |
| **Orchestrator-Workers** | یک LLM کار را تقسیم و بین Workerها پخش می‌کند | تغییر در چند فایل کد |
| **Evaluator-Optimizer** | یک LLM تولید می‌کند، دیگری نقد می‌کند، تکرار | ترجمه با بازبینی |

### چهار الگوی Agentic (چارچوب Andrew Ng)

1. **Reflection:** مدل خروجی خودش را نقد و اصلاح می‌کند. بهترین نتیجه وقتی است که بازخورد بیرونی دارد (خروجی تست، خطای کامپایل).
2. **Tool Use:** مدل با ابزار به داده و عمل دسترسی پیدا می‌کند (جستجو، اجرای کد، API).
3. **Planning:** مدل کار را به مراحل می‌شکند و ترتیب اجرا را تعیین می‌کند.
4. **Multi-Agent Collaboration:** چند Agent با نقش‌های متفاوت روی یک کار.

```mermaid
flowchart TB
    subgraph Reflection
      G[تولید] --> C[نقد] --> G
    end
    subgraph Planning
      P[برنامه] --> S1[مرحله ۱] --> S2[مرحله ۲] --> S3[مرحله ۳]
    end
```

### تمرین

یک Evaluator-Optimizer بسازید که یک ایمیل بنویسد، با یک Rubric سه‌معیاره نقد کند و حداکثر سه دور اصلاح کند.

---

## ۵. Prompt Engineering و Context Engineering

### Prompt Engineering

- **واضح و مستقیم:** فرض کنید با یک همکار باهوش که هیچ زمینه‌ای ندارد حرف می‌زنید.
- **نقش و هدف:** بگویید مدل کیست و خروجی برای چه کسی و چه کاری است.
- **مثال (Few-shot):** دو یا سه نمونه ورودی/خروجی، متنوع و نماینده.
- **ساختار:** بخش‌ها را با تگ یا عنوان جدا کنید (دستورالعمل، داده، مثال، قالب خروجی).
- **قالب خروجی:** صریح بگویید (JSON با Schema، Markdown، طول).
- **فضای فکر کردن:** برای مسائل چندمرحله‌ای اجازه استدلال قبل از پاسخ.
- **دستور مثبت:** به جای «این کار را نکن»، بگویید «چه کار کن».
- **نسخه‌بندی:** Promptها را مثل کد در Git نگه دارید و با Evaluation مقایسه کنید.

### Context Engineering

Prompt Engineering درباره «چه بنویسم» است؛ Context Engineering درباره «**در هر لحظه چه چیزی در Context Window باشد**». در Agentها که ده‌ها مرحله اجرا می‌شوند، این مهم‌تر از خود Prompt است.

اصول:

- **Context منبع محدود است.** با بزرگ شدن Context، دقت مدل در یادآوری کم می‌شود (Context Rot). هدف: کوچک‌ترین مجموعه Token با بیشترین سیگنال.
- **System Prompt در «ارتفاع درست»:** نه قواعد سفت if/else، نه کلی‌گویی مبهم.
- **ابزارهای کم و بدون هم‌پوشانی:** اگر یک انسان نتواند بگوید کدام ابزار مناسب است، مدل هم نمی‌تواند.
- **Just-in-time retrieval:** به جای ریختن همه داده در Context، شناسه‌ها (مسیر فایل، لینک، ID) نگه دارید و Agent در صورت نیاز بخواند.
- **Compaction:** وقتی Context پر می‌شود، تاریخچه را خلاصه کنید و با خلاصه ادامه دهید.
- **Structured Note-taking:** Agent یادداشت پیشرفت را بیرون از Context (فایل، دیتابیس) می‌نویسد و بعد می‌خواند.
- **Sub-agents:** کارهای جستجوی سنگین را به Agent فرعی با Context تمیز بدهید و فقط خلاصه را برگردانید.

```mermaid
flowchart LR
    SP[System Prompt] --> CW((Context Window))
    TD[تعریف ابزارها] --> CW
    MH[تاریخچه خلاصه‌شده] --> CW
    RD[داده بازیابی‌شده] --> CW
    NT[یادداشت‌های Agent] --> CW
    CW --> LLM[LLM]
```

---

## ۶. API، Tool Calling و MCP

### Tool Calling

مدل خودش ابزار را اجرا نمی‌کند؛ یک درخواست ساختاریافته (نام ابزار + آرگومان‌ها) برمی‌گرداند، کد شما اجرا می‌کند و نتیجه را برمی‌گرداند.

تعریف ابزار خوب:

```json
{
  "name": "search_orders",
  "description": "جستجوی سفارش‌های یک مشتری. وقتی کاربر درباره وضعیت سفارش می‌پرسد استفاده کن. حداکثر ۲۰ نتیجه، جدیدترین اول.",
  "input_schema": {
    "type": "object",
    "properties": {
      "customer_id": {"type": "string", "description": "شناسه مشتری، مثل C-1042"},
      "status": {"type": "string", "enum": ["pending", "shipped", "delivered"]}
    },
    "required": ["customer_id"]
  }
}
```

اصول طراحی ابزار برای Agent:

- **ابزار برای Agent طراحی کنید، نه کپی مستقیم API.** یک ابزار `schedule_meeting` بهتر از سه ابزار `list_users` + `list_events` + `create_event` است.
- **Description مثل مستندات برای یک همکار جدید:** کی استفاده شود، محدودیت‌ها، قالب ورودی.
- **پاسخ معنادار و کم‌حجم:** نام به جای UUID، صفحه‌بندی، فیلتر، و محدودیت طول.
- **خطای قابل اصلاح:** پیام خطا بگوید چه چیزی را چطور درست کند.
- **ابزارها را Evaluate کنید:** با سناریوهای واقعی ببینید Agent ابزار درست را با آرگومان درست صدا می‌زند یا نه.

### MCP (Model Context Protocol)

پروتکل باز برای اتصال ابزارها و داده به اپلیکیشن‌های AI. به جای نوشتن یک Integration جدا برای هر مدل و هر ابزار، یک MCP Server می‌سازید که هر Client سازگار (مثل Claude، IDEها و Agent SDKها) از آن استفاده می‌کند.

```mermaid
flowchart LR
    H[Host: اپلیکیشن AI] --> C1[MCP Client]
    C1 <--> S1[MCP Server: GitHub]
    C1 <--> S2[MCP Server: Database]
    C1 <--> S3[MCP Server: سرویس شما]
```

سه مفهوم اصلی Server: **Tools** (عمل)، **Resources** (داده خواندنی)، **Prompts** (قالب‌های آماده).

### مهندسی API و Backend

- **FastAPI** برای ساخت سرویس Python: Type hints، Validation خودکار با Pydantic، مستندات OpenAPI.
- **Streaming:** پاسخ را Token به Token به کاربر نشان دهید (SSE).
- **کارهای طولانی:** صف (Queue) + Worker + وضعیت قابل پیگیری، نه یک درخواست HTTP که ۲ دقیقه باز می‌ماند.
- **Retry با Backoff** برای خطاهای Rate Limit و Timeout، و **Idempotency** برای ابزارهایی که تغییر ایجاد می‌کنند.

---

## ۷. Memory، State و Orchestration

| نوع حافظه | کجا نگه داشته می‌شود | کاربرد |
|---|---|---|
| **Short-term** | تاریخچه پیام‌ها در Context | گفتگوی جاری |
| **Working state** | متغیرهای State در کد (مثلاً Graph state) | مرحله فعلی، نتایج میانی |
| **Long-term** | دیتابیس، فایل، Vector store | ترجیحات کاربر، دانش قبلی |
| **Episodic** | لاگ اجراهای قبلی | یادگیری از تجربه‌های گذشته |

### State Management

- State را **صریح** تعریف کنید (یک Schema) تا قابل تست، ذخیره و بازیابی باشد.
- **Checkpointing:** ذخیره State بعد از هر مرحله تا بعد از خطا یا توقف بشود ادامه داد.
- **Session:** شناسه‌ای که تاریخچه و State یک گفتگو را به هم وصل می‌کند.

### Orchestration

هماهنگی مراحل، ابزارها و Agentها. دو سبک:

- **کد-محور (Code-first):** شما حلقه و ترتیب را در Python می‌نویسید. ساده و قابل کنترل.
- **Graph-محور:** مراحل گره‌های یک گراف‌اند و یال‌ها شرطی‌اند (مثل LangGraph). مناسب Workflowهای پیچیده با شاخه، حلقه و توقف.

### Human-in-the-loop

برای کارهای پرریسک (پرداخت، حذف، ارسال ایمیل) Agent متوقف می‌شود، تأیید انسان را می‌گیرد و ادامه می‌دهد. این نیاز به Checkpointing دارد.

```mermaid
stateDiagram-v2
    [*] --> Plan
    Plan --> Act
    Act --> Review
    Review --> Act: نیاز به اصلاح
    Review --> Approval: عمل پرریسک
    Approval --> Act: تأیید
    Approval --> [*]: رد
    Review --> [*]: تمام شد
```

---

## ۸. Single-Agent و Multi-Agent

| | Single-Agent | Multi-Agent |
|---|---|---|
| پیچیدگی | کم | زیاد |
| هزینه Token | کمتر | چند برابر |
| Debug | آسان‌تر | سخت‌تر |
| مناسب | بیشتر محصولات | کارهای قابل موازی‌سازی و پهن (مثل تحقیق گسترده) |

**توصیه:** با Single-Agent شروع کنید. Multi-Agent فقط وقتی که:

- کار به زیرکارهای مستقل و موازی شکسته می‌شود،
- Context یک Agent برای کل کار کافی نیست،
- یا ابزارها آن‌قدر زیادند که یک Agent در انتخاب گیج می‌شود.

الگوهای رایج Multi-Agent:

- **Orchestrator / Supervisor:** یک Agent اصلی کار را پخش و نتایج را جمع می‌کند.
- **Handoff:** Agent کار را به Agent تخصصی دیگر منتقل می‌کند (مثل پشتیبانی ← فروش).
- **Agents as tools:** یک Agent مثل یک ابزار برای Agent دیگر صدا زده می‌شود.

```mermaid
flowchart TB
    O[Orchestrator] --> W1[Worker: تحقیق]
    O --> W2[Worker: تحلیل]
    O --> W3[Worker: نوشتن]
    W1 --> O
    W2 --> O
    W3 --> O
```

---

## ۹. Agent Harness Engineering

**Harness** همه چیزی است که دور مدل ساخته می‌شود تا Agent در عمل کار کند: حلقه اجرا، ابزارها، مدیریت Context، دسترسی‌ها، محیط اجرا، ذخیره State، و قواعد توقف. دو Agent با یک مدل یکسان، با Harness متفاوت، نتایج کاملاً متفاوت می‌گیرند.

اجزای Harness:

| جزء | سؤالی که جواب می‌دهد |
|---|---|
| Agent loop | کی ادامه بدهد، کی متوقف شود؟ |
| Tool set | به چه چیزی دسترسی دارد؟ |
| Context management | چه چیزی در Context بماند؟ Compaction کی؟ |
| Permissions / Sandbox | چه کاری بدون تأیید مجاز است؟ |
| Persistence | پیشرفت کجا ذخیره می‌شود تا جلسه بعد ادامه دهد؟ |
| Verification | Agent چطور می‌فهمد کارش درست است؟ (تست، Linter، اسکرین‌شات) |

### کارهای طولانی (Long-running agents)

- کار را به **قدم‌های کوچک و قابل‌تأیید** بشکنید، نه یک پرش بزرگ.
- یک فایل **پیشرفت** (مثلاً `progress.md` یا لیست ویژگی‌ها با وضعیت) نگه دارید که هر جلسه اول آن را بخواند.
- از **Git** به عنوان حافظه و نقطه بازگشت استفاده کنید.
- قبل از اعلام «تمام شد»، Agent باید **خودش تست کند**.
- یک **Initializer** محیط را آماده کند و جلسه‌های بعدی فقط پیشرفت تدریجی بدهند.

---

## ۱۰. Evaluation، Testing و Observability

بدون Evaluation نمی‌دانید تغییر شما بهتر کرد یا بدتر. این مهم‌ترین مهارت یک AI Engineer است.

### چرخه Evaluation

```mermaid
flowchart LR
    A[جمع‌آوری Trace واقعی] --> B[Error Analysis: خواندن و دسته‌بندی خطاها]
    B --> C[ساخت Eval برای خطاهای پرتکرار]
    C --> D[تغییر Prompt / ابزار / مدل]
    D --> E[اجرای Eval و مقایسه]
    E --> A
```

### انواع Eval

| نوع | چه چیزی را می‌سنجد | مثال |
|---|---|---|
| **Code-based assertion** | قواعد قطعی | خروجی JSON معتبر است؟ ابزار درست صدا زده شد؟ |
| **LLM-as-a-judge** | کیفیت ذهنی | پاسخ مؤدبانه و کامل است؟ (با Rubric روشن و پاسخ دودویی Pass/Fail) |
| **Human review** | حقیقت مبنا | بررسی دستی نمونه‌ها، کالیبره کردن Judge |
| **End-to-end task success** | نتیجه نهایی | Agent واقعاً سفارش را پیدا کرد؟ |
| **Trajectory eval** | مسیر | چند مرحله؟ ابزار اضافه صدا زد؟ |

### اصول

- **Error Analysis قبل از Metric:** اول ۵۰ تا ۱۰۰ Trace واقعی را بخوانید و خطاها را دسته‌بندی کنید؛ بعد برای دسته‌های مهم Eval بسازید.
- **Dataset کوچک ولی واقعی** بهتر از Dataset بزرگ مصنوعی است. از ۲۰ تا ۵۰ مثال شروع کنید.
- **Judge را با برچسب انسانی بسنجید** (توافق Judge و انسان).
- **Eval در CI:** هر تغییر Prompt مثل تغییر کد با تست اجرا شود.
- **Regression set:** هر باگ واقعی یک تست دائمی شود.

### Observability

- **Tracing:** ثبت همه فراخوانی‌های LLM و ابزار با ورودی، خروجی، Token، هزینه و زمان (ابزارها: Arize Phoenix، LangSmith، OpenTelemetry).
- **Metrics در تولید:** نرخ موفقیت، تأخیر p50/p95، هزینه هر کار، نرخ خطای ابزار، نرخ دخالت انسان.
- **Feedback کاربر:** 👍/👎 و اصلاحات کاربر را به Trace وصل کنید.

---

## ۱۱. Security، Guardrails و Reliability

### تهدیدهای اصلی (بر اساس OWASP Top 10 for LLM Applications)

| تهدید | شرح | دفاع |
|---|---|---|
| **Prompt Injection** | دستور مخرب در ورودی کاربر یا داده خارجی (ایمیل، صفحه وب، فایل) | داده خارجی را دستور حساب نکنید؛ جداسازی، حداقل دسترسی، تأیید انسانی |
| **Sensitive Information Disclosure** | نشت داده خصوصی یا System Prompt | داده حساس را در Context نگذارید؛ فیلتر خروجی |
| **Excessive Agency** | Agent دسترسی یا اختیار بیش از نیاز دارد | حداقل ابزار و دسترسی؛ تأیید برای اعمال برگشت‌ناپذیر |
| **Improper Output Handling** | اجرای مستقیم خروجی مدل (SQL، HTML، Shell) | خروجی را مثل ورودی کاربر نامطمئن بدانید و Validate کنید |
| **Supply Chain** | مدل، پکیج یا MCP Server ناامن | فقط منابع معتبر، نسخه ثابت |
| **Unbounded Consumption** | مصرف بی‌حد Token و هزینه | سقف مراحل، سقف هزینه، Rate Limit |

### «سه‌گانه خطرناک»

اگر یک Agent هم‌زمان (۱) به داده خصوصی دسترسی دارد، (۲) محتوای نامطمئن می‌خواند، و (۳) می‌تواند به بیرون داده بفرستد، یک Prompt Injection می‌تواند داده را بیرون ببرد. حداقل یکی از این سه را قطع کنید.

### Guardrails

- **Input guardrails:** تشخیص Injection، موضوع خارج از دامنه، داده حساس.
- **Output guardrails:** بررسی Schema، محتوای ممنوع، ادعای بدون منبع.
- **Action guardrails:** فهرست مجاز ابزارها، تأیید انسانی، Sandbox برای اجرای کد.

### Production Reliability

- Timeout و Retry با Backoff، Fallback به مدل دیگر.
- سقف مراحل و هزینه برای هر کار.
- Idempotency برای اعمالی که تغییر ایجاد می‌کنند.
- انتشار تدریجی (Feature flag، درصد کاربران) و امکان بازگشت سریع.
- نسخه‌بندی Prompt و مدل؛ هر تغییر مدل یعنی اجرای دوباره Evalها.

---

## ۱۲. AI Product Discovery و AI-Native UX

### Discovery: آیا AI راه‌حل درستی است؟

سؤال‌ها قبل از ساختن:

1. **مشکل واقعی چیست** و الان چطور حل می‌شود؟ هزینه‌اش چقدر است؟
2. **تحمل خطا چقدر است؟** اگر AI در ۱۰٪ موارد اشتباه کند، چه اتفاقی می‌افتد؟
3. **داده و Context لازم در دسترس است؟**
4. **Automation یا Augmentation؟** جایگزین انسان، یا کمک به او؟ (معمولاً شروع با Augmentation امن‌تر است.)
5. **معیار موفقیت چیست** و چطور اندازه‌گیری می‌شود؟

روش: قبل از کد، ۱۰ تا ۲۰ مثال واقعی جمع کنید و دستی با یک LLM امتحان کنید (**Wizard of Oz / Prompt prototype**). اگر دستی کار نکرد، Agent هم کار نمی‌کند.

### AI-Native UX

- **انتظار درست بسازید:** بگویید AI چه کاری می‌کند و چه کاری نه.
- **شفافیت:** نشان دهید Agent چه کرد (مراحل، منابع، ابزارها).
- **کنترل کاربر:** ویرایش، تأیید، لغو، و بازگشت.
- **مدیریت عدم قطعیت:** نشان دادن منبع و سطح اطمینان؛ اجازه «نمی‌دانم».
- **حالت خطا طراحی شود:** وقتی AI شکست می‌خورد، مسیر جایگزین چیست؟
- **Feedback loop:** جمع‌آوری بازخورد درون محصول برای بهبود.
- **تأخیر:** Streaming، نمایش پیشرفت، و کار پس‌زمینه برای کارهای طولانی.

---

## ۱۳. AI Economics

### فرمول پایه هزینه هر کار

```
هزینه هر کار = Σ (Token ورودی × قیمت ورودی + Token خروجی × قیمت خروجی) برای همه فراخوانی‌ها
              + هزینه ابزارها و زیرساخت
```

یک Agent با ۱۰ مرحله، هر مرحله کل تاریخچه را دوباره می‌فرستد؛ پس هزینه با تعداد مراحل **بیشتر از خطی** رشد می‌کند.

### اهرم‌های کاهش هزینه

| اهرم | اثر |
|---|---|
| **Model routing** | کارهای ساده با مدل کوچک، کارهای سخت با مدل بزرگ |
| **Prompt caching** | بخش ثابت Prompt (System Prompt، ابزارها، اسناد) کش شود |
| **Context کوچک‌تر** | Compaction، خلاصه‌سازی، بازیابی هدفمند |
| **Batch API** | کارهای غیرفوری با قیمت کمتر |
| **کاهش مراحل** | Workflow به جای Agent وقتی مسیر مشخص است |
| **سقف هزینه** | توقف کار پرهزینه و ارجاع به انسان |

### Unit Economics محصول

- هزینه هر کاربر فعال در ماه را با درآمد هر کاربر مقایسه کنید.
- قیمت‌گذاری: اشتراک ثابت، بر اساس مصرف، یا بر اساس نتیجه.
- قیمت مدل‌ها مدام کم می‌شود؛ ولی استفاده هم بیشتر می‌شود. هزینه را از روز اول در Trace اندازه بگیرید.

---

## ۱۴. مراحل کامل ساخت یک Agent

```mermaid
flowchart TB
    A[۱. تعریف مشکل و معیار موفقیت] --> B[۲. ۲۰ مثال واقعی + Prototype دستی]
    B --> C[۳. ساده‌ترین نسخه: یک Prompt / Workflow]
    C --> D[۴. Eval اولیه]
    D --> E{کافی است؟}
    E -->|بله| H[۷. Guardrails و Observability]
    E -->|نه| F[۵. افزودن ابزار / Agent loop]
    F --> G[۶. Error Analysis و تکرار]
    G --> D
    H --> I[۸. انتشار محدود + Feedback]
    I --> J[۹. پایش و بهبود مداوم]
    J --> G
```

1. **تعریف:** کاربر کیست، چه کاری را انجام می‌دهد، موفقیت یعنی چه (یک عدد قابل اندازه‌گیری).
2. **مثال‌ها:** ۲۰ ورودی واقعی با خروجی مطلوب. این اولین Eval set شماست.
3. **ساده‌ترین نسخه:** یک Prompt خوب. اندازه بگیرید.
4. **Eval اولیه:** Code assertion + یک Judge ساده.
5. **افزودن پیچیدگی فقط با دلیل:** ابزار، RAG، حلقه Agent.
6. **Error Analysis:** Traceها را بخوانید، خطاها را دسته‌بندی و پرتکرارها را رفع کنید.
7. **ایمن‌سازی:** حداقل دسترسی، Guardrail، سقف مراحل و هزینه، Tracing.
8. **انتشار محدود:** چند کاربر واقعی، Feedback درون محصول.
9. **بهبود مداوم:** Traceهای تولید ← Eval جدید ← بهبود.

---

## ۱۵. چارچوب Agile برای استارتاپ AI

تفاوت محصول AI با نرم‌افزار معمولی: رفتار سیستم **احتمالی** است. پس «تمام شد» یعنی «Eval از آستانه گذشت»، نه «کد نوشته شد».

### اسپرینت یک‌هفته‌ای پیشنهادی

| روز | کار |
|---|---|
| دوشنبه | مرور Metricها و Traceهای هفته قبل، انتخاب ۱ تا ۳ مشکل مهم |
| سه‌شنبه تا پنج‌شنبه | ساخت + Eval روی هر تغییر |
| جمعه | انتشار محدود، Demo داخلی، به‌روزرسانی Eval set |

### Definition of Done برای یک ویژگی AI

- [ ] Eval set برای این ویژگی وجود دارد (حداقل ۲۰ مثال)
- [ ] نرخ موفقیت از آستانه توافق‌شده بالاتر است
- [ ] Regression روی Evalهای قبلی ندارد
- [ ] Tracing و Metric هزینه فعال است
- [ ] Guardrail و حالت خطا طراحی شده
- [ ] بازخورد کاربر جمع‌آوری می‌شود

### نقش‌ها در تیم کوچک

- **AI Product Builder:** Discovery، طراحی Agent، Eval، تصمیم‌های Trade-off.
- **Domain expert:** برچسب‌زنی، تعریف «خروجی خوب»، Error Analysis.
- **Engineer:** Backend، زیرساخت، امنیت، Observability.

در استارتاپ کوچک معمولاً یک یا دو نفر همه این نقش‌ها را دارند؛ مهم این است که Error Analysis با کسی باشد که دامنه را می‌شناسد.

---

## ۱۶. منابع آموزشی

همه لینک‌ها در 2026-12-14 بررسی شدند و باز می‌شوند (لینک O'Reilly ربات‌ها را مسدود می‌کند ولی کتاب موجود است).

### منابع اصلی، به ترتیب یادگیری

| # | منبع | سطح | پوشش | لینک |
|---|---|---|---|---|
| 1 | **Agentic AI** — Andrew Ng (DeepLearning.AI) | متوسط | Reflection، Tool Use، Planning، Multi-Agent، Evals؛ Python بدون فریم‌ورک | https://www.deeplearning.ai/courses/agentic-ai/ |
| 2 | **Hugging Face AI Agents Course** (رایگان) | مقدماتی تا پیشرفته | ساخت عملی، فریم‌ورک‌ها، پروژه نهایی | https://huggingface.co/learn/agents-course |
| 3 | **OpenAI Agents SDK** | متوسط تا پیشرفته | Agents، Handoffs، Guardrails، Sessions، Tracing | https://openai.github.io/openai-agents-python/ |
| 4 | **Building Effective Agents** — Anthropic | همه سطوح | الگوهای Workflow و Agent؛ کی Agent نسازیم | https://www.anthropic.com/research/building-effective-agents |
| 5 | **LangChain Academy** | متوسط تا پیشرفته | LangGraph، State، Memory، Human-in-the-loop، Deep Agents، LangSmith | https://academy.langchain.com/ |

### منابع تخصصی برای سطح Senior

| مهارت | منبع | لینک |
|---|---|---|
| LLM Fundamentals | Andrej Karpathy — Deep Dive into LLMs like ChatGPT | https://www.youtube.com/watch?v=7xTGNNLPyMI |
| LLM Fundamentals | Hugging Face LLM Course | https://huggingface.co/learn/llm-course |
| Prompt Engineering | Anthropic Prompt Engineering Guide | https://platform.claude.com/docs/en/build-with-claude/prompt-engineering/overview |
| Prompt Engineering | OpenAI Prompt Engineering Guide | https://developers.openai.com/api/docs/guides/prompt-engineering |
| Context Engineering | Anthropic — Effective Context Engineering for AI Agents | https://www.anthropic.com/research/effective-context-engineering-for-ai-agents |
| Tool Design | Anthropic — Writing Effective Tools for Agents | https://www.anthropic.com/research/writing-tools-for-agents |
| Agent Harness | Anthropic — Effective Harnesses for Long-running Agents | https://www.anthropic.com/research/effective-harnesses-for-long-running-agents |
| Agent Harness | Claude Agent SDK | https://code.claude.com/docs/en/agent-sdk/overview |
| Evaluation | Hamel Husain — Your AI Product Needs Evals | https://hamel.dev/blog/posts/evals/ |
| Evaluation / Observability | Arize Phoenix | https://arize.com/docs/phoenix |
| MCP | Model Context Protocol Docs | https://modelcontextprotocol.io/ |
| API و Backend | FastAPI | https://fastapi.tiangolo.com/ |
| امنیت | OWASP Gen AI Security Project (LLM Top 10) | https://genai.owasp.org/llm-top-10/ |
| معماری و اقتصاد | Chip Huyen — *AI Engineering* (O'Reilly, 2025) | https://www.oreilly.com/library/view/ai-engineering/9781098166298/ |
| معماری سیستم (تکمیلی) | Full Stack Deep Learning — بیشتر محتوا مربوط به ۲۰۲۱ تا ۲۰۲۳ | https://fullstackdeeplearning.com/ |
| AI UX | Google People + AI Guidebook | https://pair.withgoogle.com/guidebook/ |
| AI Product | AI Product Management — Duke University (Coursera) | https://www.coursera.org/specializations/ai-product-management-duke |

### منابع تکمیلی

این‌ها در 2026-12-14 اضافه و بررسی شدند و همه باز می‌شوند. هنوز هیچ‌کدام را کامل نخوانده یا اجرا نکرده‌ام.

| مهارت | منبع | لینک |
|---|---|---|
| Context Engineering | Anthropic Engineering — فهرست همه مقاله‌ها | https://www.anthropic.com/engineering |
| Agent Harness | Awesome Harness — فهرست منابع (کوچک: ۱۱ ستاره، آخرین به‌روزرسانی آوریل ۲۰۲۶) | https://github.com/Turi-Labs/awesome-harness |
| Agentic Engineering | Awesome Agentic Engineering Resources — فهرست منابع (EthicalML) | https://github.com/EthicalML/awesome-agentic-engineering-resources |
| Evaluation / Observability | Phoenix — کد متن‌باز (GitHub) | https://github.com/Arize-ai/phoenix |
| Evaluation / Observability | Arize AI — How To Debug AI Agents: Tracing, Observability & Evals (ویدیو) | https://www.youtube.com/watch?v=nWNWrtCDqaY |
| Agent در Production | Google Cloud Tech — How Google engineers build AI agents in production (ویدیو) | https://www.youtube.com/watch?v=BKVDdL1InsA |
| API و Backend | FastAPI Tutorial — آموزش قدم‌به‌قدم | https://fastapi.tiangolo.com/tutorial/ |
| امنیت | OWASP Gen AI Security Project — صفحه اصلی | https://genai.owasp.org/ |
| معماری و اقتصاد | Chip Huyen — وبلاگ و مقاله‌ها | https://huyenchip.com/ |
| دوره‌های کوتاه | DeepLearning.AI — همه دوره‌ها | https://www.deeplearning.ai/courses |

### یک فریم‌ورک انتخاب کنید

OpenAI Agents SDK، Claude Agent SDK و LangGraph هم‌پوشانی زیادی دارند. برای شروع **یکی** را عمیق یاد بگیرید (یا اصلاً بدون فریم‌ورک، مثل دوره Andrew Ng) و بقیه را فقط برای مقایسه بخوانید.

---

## ۱۷. نقشه راه ۴ هفته اول

هدف ۴ هفته: **یک Agent کوچک واقعی با Eval**، نه انتشار عمومی. هر هفته حدود ۱۰ تا ۱۵ ساعت.

| هفته | یادگیری | ساخت | خروجی قابل تحویل |
|---|---|---|---|
| **۱** | Andrew Ng — Agentic AI (ماژول‌های Reflection و Tool Use) + مقاله Building Effective Agents | انتخاب یک مسئله واقعی؛ ۲۰ مثال؛ Prototype دستی | سند یک‌صفحه‌ای مسئله + Eval set اولیه |
| **۲** | Hugging Face Course (واحدهای منتخب) + مستندات یک SDK | Agent با ۲ تا ۳ ابزار؛ Tracing | Agent اجرایی + Trace |
| **۳** | Context Engineering + Evals (Hamel، Phoenix) | Error Analysis روی ۵۰ Trace؛ LLM Judge؛ Eval در CI | گزارش خطاها + نرخ موفقیت قبل/بعد |
| **۴** | Harness + OWASP LLM Top 10 | Guardrails، سقف هزینه، Human-in-the-loop؛ API با FastAPI | نسخه آزمایشی برای ۳ تا ۵ کاربر واقعی |

---

## ۱۸. مسیر ۶ ماهه تا Senior AI Product Builder

| ماه | تمرکز | نشانه پیشرفت |
|---|---|---|
| **۱** | پایه‌ها + اولین Agent با Eval (بخش ۱۷) | Agent با Eval set و Tracing |
| **۲** | Context Engineering، RAG، Memory، MCP | ساخت یک MCP Server برای سرویس خودتان |
| **۳** | Evaluation پیشرفته، Observability تولید | Dashboard کیفیت و هزینه؛ Eval خودکار در CI |
| **۴** | Security، Guardrails، Reliability | بررسی امنیتی بر اساس OWASP؛ Red-teaming Agent خودتان |
| **۵** | Multi-Agent (فقط در صورت نیاز)، Harness برای کارهای طولانی، AI Economics | مدل هزینه هر کاربر؛ کاهش هزینه با Routing و Caching |
| **۶** | Product Discovery، AI UX، System Design، مالکیت فنی | محصول با کاربر واقعی، Metric موفقیت، و سند معماری |

معیار Senior بودن: نه تعداد دوره‌ها، بلکه اینکه بتوانید برای یک محصول واقعی تصمیم بگیرید **Agent بسازیم یا نه، با چه معماری، با چه هزینه‌ای، و چطور بفهمیم کار می‌کند**.

---

## ۱۹. چک‌لیست مهارت‌ها

هر مهارت وقتی تیک می‌خورد که «نشانه تسلط» آن را انجام داده باشید.

| | مهارت | نشانه تسلط |
|---|---|---|
| [ ] | Agent Design | می‌توانم توضیح دهم چرا برای یک مسئله Workflow یا Agent انتخاب کردم |
| [ ] | LLM Fundamentals | Token، Context Window و Sampling را با مثال هزینه توضیح می‌دهم |
| [ ] | Prompt Engineering | Promptهایم نسخه‌بندی و با Eval مقایسه شده‌اند |
| [ ] | Context Engineering | Compaction یا Just-in-time retrieval را پیاده کرده‌ام |
| [ ] | API & Tool Calling | ابزارهایی با Description و خطای قابل اصلاح ساخته‌ام و Eval کرده‌ام |
| [ ] | Memory & State Management | State صریح با Checkpoint و ادامه بعد از توقف دارم |
| [ ] | Orchestration | یک Workflow با شاخه و Human-in-the-loop ساخته‌ام |
| [ ] | Agent Harness Engineering | Agentی دارم که کار چندجلسه‌ای را با فایل پیشرفت ادامه می‌دهد |
| [ ] | Evaluation & Error Analysis | Error Analysis روی ۵۰+ Trace و Eval در CI دارم |
| [ ] | Guardrails & Security | Agent خودم را با سناریوهای Prompt Injection تست کرده‌ام |
| [ ] | Deployment & Observability | Tracing، Metric هزینه و تأخیر در تولید دارم |
| [ ] | AI Product Discovery | قبل از ساخت، Prototype دستی با مثال واقعی آزموده‌ام |
| [ ] | AI Economics | هزینه هر کار و هر کاربر را می‌دانم و کاهش داده‌ام |
| [ ] | AI-Native UX | رابط کاربری شفافیت، کنترل و حالت خطا دارد |
| [ ] | AI System Design | سند معماری با Trade-offها برای یک محصول واقعی نوشته‌ام |

---

## ۲۰. واژه‌نامه

| اصطلاح | معنی |
|---|---|
| Agent | LLM در حلقه‌ای که ابزار صدا می‌زند و مسیر را خودش تعیین می‌کند |
| Workflow | ترکیب فراخوانی‌های LLM با مسیر از پیش تعیین‌شده در کد |
| Tool Calling | درخواست ساختاریافته مدل برای اجرای یک تابع |
| MCP | پروتکل استاندارد اتصال ابزار و داده به اپلیکیشن‌های AI |
| Context Window | حداکثر Tokenی که مدل در یک فراخوانی می‌بیند |
| Context Engineering | انتخاب و مدیریت آنچه در هر لحظه در Context است |
| Compaction | خلاصه کردن تاریخچه برای آزاد کردن Context |
| RAG | بازیابی اسناد مرتبط و قرار دادن در Context |
| Harness | کد و زیرساخت دور مدل: حلقه، ابزار، دسترسی، State |
| Eval | تست خودکار کیفیت خروجی سیستم AI |
| LLM-as-a-judge | استفاده از یک LLM برای ارزیابی خروجی LLM دیگر |
| Trace | ثبت کامل یک اجرا: همه فراخوانی‌ها، ورودی‌ها و خروجی‌ها |
| Guardrail | بررسی ورودی، خروجی یا عمل برای جلوگیری از رفتار ناخواسته |
| Prompt Injection | دستور مخرب پنهان در ورودی یا داده خارجی |
| Human-in-the-loop | توقف برای تأیید انسان قبل از عمل مهم |
| Model Routing | انتخاب مدل بر اساس سختی کار برای کاهش هزینه |
| Prompt Caching | کش کردن بخش ثابت Prompt برای کاهش هزینه و تأخیر |
