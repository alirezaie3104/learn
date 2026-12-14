# مبانی Git

- **موضوع:** Git
- **تاریخ:** 2026-12-14
- **منبع:** https://git-scm.com/book

## خلاصه

Git تاریخچه تغییرات فایل‌ها را نگه می‌دارد. هر تغییر سه مرحله دارد: ویرایش ← `add` (stage) ← `commit`.

## نکات اصلی

- `git status` همیشه بگوید کجا هستید.
- `git add <file>` فایل را برای commit آماده می‌کند.
- `git commit -m "..."` یک نقطه ذخیره می‌سازد.
- `git push` / `git pull` با GitHub همگام می‌کند.
- `git log --oneline` تاریخچه خلاصه.
- `git checkout -b <name>` شاخه جدید می‌سازد.

## مثال

```bash
git status
git add notes/git/01-basics.md
git commit -m "notes(git): add basics"
git push
```

## سؤال‌های باز

- تفاوت `merge` و `rebase`؟
