# learn

مخزن شخصی یادگیری: یادداشت‌ها، تمرین‌ها، پروژه‌ها و منابع در یک جا.

A personal learning repository: notes, exercises, projects and resources in one place.

## ساختار پوشه‌ها

```
learn/
├── notes/        یادداشت‌های هر موضوع (هر موضوع یک پوشه)
├── exercises/    تمرین‌ها و حل‌ها
├── projects/     پروژه‌های کوچک و بزرگ
├── resources/    لینک‌ها، کتاب‌ها و دوره‌ها
├── templates/    قالب آماده برای یادداشت و تمرین
└── docs/         راهنمای کلون کردن و دسترسی با حساب‌های دیگر
```

## شروع سریع

```bash
git clone https://github.com/alirezaie3104/learn.git
cd learn
```

- راهنمای کامل نصب و کلون روی سیستم: [docs/getting-started.md](docs/getting-started.md)
- دسترسی دادن به حساب‌های دیگر GitHub: [docs/collaboration.md](docs/collaboration.md)
- قواعد نام‌گذاری و افزودن محتوا: [CONTRIBUTING.md](CONTRIBUTING.md)

## افزودن یک یادداشت جدید

1. یک پوشه برای موضوع در `notes/` بسازید، مثلاً `notes/python/`.
2. قالب `templates/note.md` را در آن کپی کنید و نامش را عوض کنید، مثلاً `01-variables.md`.
3. تغییرات را commit و push کنید.

```bash
git add .
git commit -m "notes(python): add variables"
git push
```
