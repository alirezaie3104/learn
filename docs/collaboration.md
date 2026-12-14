# دسترسی با حساب‌های دیگر GitHub

مخزن **عمومی (Public)** است، پس:

| کار | چه کسی می‌تواند؟ |
|-----|------------------|
| دیدن و کلون کردن | همه، حتی بدون حساب |
| push کردن (تغییر مستقیم) | فقط مالک و **Collaborator**ها |
| پیشنهاد تغییر | همه، با Fork و Pull Request |

## اضافه کردن حساب دیگر به عنوان Collaborator

این کار را با حساب مالک (`alirezaie3104`) انجام دهید:

1. به https://github.com/alirezaie3104/learn/settings/access بروید
   (یا: صفحه مخزن ← **Settings** ← **Collaborators**).
2. روی **Add people** بزنید.
3. نام کاربری یا ایمیل حساب دیگر را وارد کنید و **Add to repository** را بزنید.
4. با حساب دوم وارد GitHub شوید و دعوت را قبول کنید:
   ایمیل دعوت، یا مستقیم https://github.com/alirezaie3104/learn/invitations

بعد از قبول دعوت، حساب دوم هم می‌تواند push کند.

> برای حساب‌های شخصی، همه Collaboratorها دسترسی نوشتن دارند. اگر سطح دسترسی دقیق‌تر (فقط خواندن، مدیریت و ...) لازم دارید، مخزن باید در یک Organization باشد.

## محافظت از شاخه main (اختیاری)

اگر می‌خواهید هیچ حسابی مستقیم روی `main` push نکند و همه تغییرات با Pull Request بیاید:

Settings ← **Branches** (یا **Rules → Rulesets**) ← **Add rule** برای `main` ← گزینه **Require a pull request before merging** را روشن کنید.

## استفاده از چند حساب GitHub روی یک کامپیوتر

ساده‌ترین روش SSH با یک کلید جدا برای هر حساب است.

### ۱. ساخت کلید برای هر حساب

```bash
ssh-keygen -t ed25519 -C "account-1" -f ~/.ssh/id_github_1
```

```bash
ssh-keygen -t ed25519 -C "account-2" -f ~/.ssh/id_github_2
```

محتوای فایل `.pub` هر کلید را در حساب مربوطه بگذارید:
GitHub ← Settings ← **SSH and GPG keys** ← **New SSH key**.

### ۲. تنظیم فایل `~/.ssh/config`

```
Host github-1
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_github_1
    IdentitiesOnly yes

Host github-2
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_github_2
    IdentitiesOnly yes
```

### ۳. کلون با حساب دلخواه

با حساب اول:

```bash
git clone git@github-1:alirezaie3104/learn.git
```

با حساب دوم:

```bash
git clone git@github-2:alirezaie3104/learn.git learn-account2
```

برای اینکه commitهای هر کلون به نام حساب درست ثبت شود، داخل همان پوشه بزنید:

```bash
git config user.name "ACCOUNT_2_USERNAME"
git config user.email "ACCOUNT_2_EMAIL"
```

### عوض کردن حساب برای کلونی که از قبل دارید

```bash
git remote set-url origin git@github-2:alirezaie3104/learn.git
```
