# کلون کردن مخزن روی سیستم خودتان

## ۱. نصب Git

| سیستم | روش |
|-------|-----|
| Windows | از https://git-scm.com/download/win دانلود و نصب کنید (گزینه‌های پیش‌فرض خوب‌اند) |
| macOS | در Terminal بزنید `xcode-select --install` |
| Linux (Ubuntu/Debian) | `sudo apt install git` |

بررسی نصب:

```bash
git --version
```

## ۲. معرفی خودتان به Git (فقط یک بار)

```bash
git config --global user.name "alirezaie3104"
git config --global user.email "YOUR_EMAIL@example.com"
```

اگر نمی‌خواهید ایمیل واقعی‌تان در تاریخچه عمومی دیده شود، از ایمیل no-reply گیت‌هاب استفاده کنید:
GitHub ← Settings ← Emails ← گزینه **Keep my email addresses private** را روشن کنید و ایمیلی که به شکل `...@users.noreply.github.com` نشان می‌دهد را بگذارید.

## ۳. کلون کردن

پوشه‌ای که می‌خواهید مخزن آنجا باشد را در Terminal (یا Git Bash در ویندوز) باز کنید:

```bash
git clone https://github.com/alirezaie3104/learn.git
cd learn
```

## ۴. اولین push

بار اول که `git push` می‌زنید، Git ورود به GitHub را می‌خواهد:

- **Windows / macOS:** یک پنجره مرورگر باز می‌شود، وارد حساب GitHub شوید و تأیید کنید.
- **Linux:** رمز عبور GitHub کار نمی‌کند. یا [GitHub CLI](https://cli.github.com) را نصب کنید و `gh auth login` بزنید، یا یک Personal Access Token بسازید (GitHub ← Settings ← Developer settings ← Personal access tokens) و آن را به جای رمز وارد کنید.

## کار روزانه

```bash
git pull                      # گرفتن آخرین تغییرات
# ... ویرایش فایل‌ها ...
git add .
git commit -m "notes(git): add branching"
git push                      # فرستادن به GitHub
```
