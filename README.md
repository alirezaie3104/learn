# learn

مخزن شخصی یادگیری: یادداشت‌ها، تمرین‌ها، پروژه‌ها و منابع در یک جا.

A personal learning repository: notes, exercises, projects and resources in one place.

## ساختار پوشه‌ها

```
learn/
├── notes/                  یادداشت‌های هر موضوع (هر موضوع یک پوشه)
│   ├── python/             01-variables.md، 02-loops.md
│   └── git/                01-basics.md
├── exercises/              تمرین‌ها و حل‌ها
│   └── python/001-fizzbuzz/  README.md، solution.py، test_solution.py
├── projects/               پروژه‌های کوچک و بزرگ
│   └── todo-app/           برنامه خط فرمان مدیریت کارها
├── resources/              لینک‌ها، کتاب‌ها و دوره‌ها
├── templates/              قالب آماده برای یادداشت و تمرین
├── scripts/                نصب روی سیستم و ساخت سریع یادداشت/تمرین
├── docs/                   راهنمای کلون کردن و دسترسی با حساب‌های دیگر
├── .github/                قالب PR و Issue، و تست خودکار (Actions)
└── .vscode/                افزونه‌های پیشنهادی VS Code
```

## شروع سریع

```bash
git clone https://github.com/alirezaie3104/learn.git
cd learn
```

یا با اسکریپت نصب (کلون + تنظیم نام و ایمیل Git) — Linux/macOS:

```bash
curl -fsSL https://raw.githubusercontent.com/alirezaie3104/learn/main/scripts/setup.sh | bash
```

Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/alirezaie3104/learn/main/scripts/setup.ps1 | iex
```

- راهنمای کامل نصب و کلون روی سیستم: [docs/getting-started.md](docs/getting-started.md)
- دسترسی دادن به حساب‌های دیگر GitHub: [docs/collaboration.md](docs/collaboration.md)
- قواعد نام‌گذاری و افزودن محتوا: [CONTRIBUTING.md](CONTRIBUTING.md)

## افزودن یک یادداشت جدید

```bash
bash scripts/new-note.sh python list-comprehension        # notes/python/03-list-comprehension.md
bash scripts/new-exercise.sh python reverse-string        # exercises/python/002-reverse-string/
```

یا دستی: قالب `templates/note.md` را در پوشه موضوع کپی کنید و نامش را شماره‌دار کنید. بعد commit و push:

```bash
git add .
git commit -m "notes(python): add variables"
git push
```
