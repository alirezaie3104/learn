# حلقه‌ها

- **موضوع:** Python
- **تاریخ:** 2026-12-14
- **منبع:** https://docs.python.org/3/tutorial/controlflow.html

## خلاصه

`for` روی اعضای یک مجموعه می‌چرخد و `while` تا وقتی شرط درست است تکرار می‌کند.

## نکات اصلی

- `range(n)` اعداد `0` تا `n-1` را می‌دهد.
- `enumerate()` اندیس و مقدار را با هم می‌دهد.
- `break` از حلقه بیرون می‌رود، `continue` به دور بعد می‌پرد.

## مثال

```python
for i, fruit in enumerate(["apple", "banana"], start=1):
    print(i, fruit)

n = 3
while n > 0:
    print(n)
    n -= 1
```

## سؤال‌های باز

- `else` بعد از `for` چه وقت اجرا می‌شود؟
