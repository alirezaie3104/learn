# scripts / اسکریپت‌ها

| اسکریپت | کار |
|---------|-----|
| `setup.sh` | کلون یا به‌روزرسانی مخزن روی Linux/macOS و تنظیم نام و ایمیل Git |
| `setup.ps1` | همان کار روی Windows (PowerShell) |
| `new-note.sh <topic> <name>` | ساخت یادداشت شماره‌دار از قالب |
| `new-exercise.sh <topic> <name>` | ساخت پوشه تمرین شماره‌دار از قالب |

نصب روی سیستم با یک دستور (Linux/macOS):

```bash
curl -fsSL https://raw.githubusercontent.com/alirezaie3104/learn/main/scripts/setup.sh | bash
```

روی Windows (PowerShell):

```powershell
irm https://raw.githubusercontent.com/alirezaie3104/learn/main/scripts/setup.ps1 | iex
```
