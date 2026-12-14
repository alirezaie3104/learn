# todo-app

یک برنامه ساده خط فرمان برای مدیریت کارها. کارها در فایل `todos.json` کنار برنامه ذخیره می‌شوند.

## اجرا

```bash
cd projects/todo-app
python src/todo.py add "خواندن فصل ۲ Pro Git"
python src/todo.py list
python src/todo.py done 1
python src/todo.py remove 1
```

## چیزی که یاد گرفتم

- کار با `argparse` برای ساخت دستورهای خط فرمان
- خواندن و نوشتن JSON
