"""A tiny command-line todo list stored in todos.json."""
import argparse
import json
from pathlib import Path

DB = Path(__file__).resolve().parent.parent / "todos.json"


def load() -> list[dict]:
    if DB.exists():
        return json.loads(DB.read_text(encoding="utf-8"))
    return []


def save(todos: list[dict]) -> None:
    DB.write_text(json.dumps(todos, ensure_ascii=False, indent=2), encoding="utf-8")


def main() -> None:
    parser = argparse.ArgumentParser(description="Simple todo list")
    sub = parser.add_subparsers(dest="cmd", required=True)
    sub.add_parser("list")
    add = sub.add_parser("add")
    add.add_argument("text")
    for name in ("done", "remove"):
        p = sub.add_parser(name)
        p.add_argument("id", type=int)
    args = parser.parse_args()

    todos = load()
    if args.cmd == "list":
        if not todos:
            print("(empty)")
        for i, t in enumerate(todos, start=1):
            print(f"{i}. [{'x' if t['done'] else ' '}] {t['text']}")
        return
    if args.cmd == "add":
        todos.append({"text": args.text, "done": False})
    else:
        if not 1 <= args.id <= len(todos):
            parser.error(f"no todo with id {args.id}")
        if args.cmd == "done":
            todos[args.id - 1]["done"] = True
        else:
            todos.pop(args.id - 1)
    save(todos)
    print("ok")


if __name__ == "__main__":
    main()
