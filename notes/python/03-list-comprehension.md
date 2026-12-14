# List Comprehension

- **موضوع:** Python
- **تاریخ:** 2026-12-14
- **منبع:** https://docs.python.org/3/tutorial/datastructures.html#list-comprehensions

## خلاصه

List comprehension راه کوتاه ساختن یک لیست تازه از روی یک مجموعه است: یک حلقه `for` (و در صورت نیاز یک شرط) در یک خط و داخل `[...]`.

## نکات اصلی

- شکل کلی: `[عبارت for متغیر in مجموعه if شرط]`. بخش `if` اختیاری است.
- معادل یک حلقه `for` است که در هر دور `append` می‌کند، ولی کوتاه‌تر و معمولاً کمی سریع‌تر.
- `if` در **آخر** فیلتر است (بعضی اعضا حذف می‌شوند). `if ... else` در **اول** انتخاب مقدار است (همه اعضا می‌مانند):
  - `[x for x in nums if x > 0]` فقط مثبت‌ها.
  - `[x if x > 0 else 0 for x in nums]` منفی‌ها صفر می‌شوند.
- چند `for` پشت سر هم به همان ترتیب حلقه‌های تودرتو خوانده می‌شوند (اولی حلقه بیرونی است).
- متغیر حلقه بیرون از comprehension دیده نمی‌شود (برخلاف حلقه `for` معمولی).
- همین شکل برای ساختارهای دیگر هم هست:
  - set: `{x % 3 for x in nums}`
  - dict: `{k: v for k, v in pairs}`
  - generator: `(x * x for x in nums)`، که لیست نمی‌سازد و اعضا را یکی‌یکی و در صورت نیاز تولید می‌کند. برای `sum()` و `max()` روی داده بزرگ مناسب است.
- اگر comprehension بیش از یک خط شد یا شرط‌های زیاد گرفت، حلقه `for` معمولی خواناتر است.
- برای کارهای جانبی مثل `print` از comprehension استفاده نکنید. فقط برای **ساختن** لیست است.

## مثال

```python
nums = [3, -1, 4, -1, 5]

# حلقه معمولی
squares = []
for n in nums:
    squares.append(n * n)

# همان با list comprehension
squares = [n * n for n in nums]                    # [9, 1, 16, 1, 25]

# فیلتر با if در آخر
positives = [n for n in nums if n > 0]             # [3, 4, 5]

# انتخاب مقدار با if/else در اول
clipped = [n if n > 0 else 0 for n in nums]        # [3, 0, 4, 0, 5]

# دو for: صاف کردن لیست تودرتو
matrix = [[1, 2], [3, 4]]
flat = [x for row in matrix for x in row]          # [1, 2, 3, 4]

# set، dict و generator
unique = {n for n in nums}                         # {3, -1, 4, 5}
lengths = {w: len(w) for w in ["hi", "python"]}    # {'hi': 2, 'python': 6}
total = sum(n * n for n in nums)                   # 52
```

## سؤال‌های باز

- چرا `[[0] * 3 for _ in range(3)]` درست کار می‌کند ولی `[[0] * 3] * 3` نه؟
- comprehension دقیقاً چقدر از حلقه `for` با `append` سریع‌تر است؟ (با `timeit` امتحان کنم)
- عملگر `:=` (walrus) داخل comprehension چه کاربردی دارد؟
