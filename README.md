**English** | [Русский](README.ru.md)

# 🧩 Dbg-View-2025

---

## ⚙️ Features

- **Functional focus mode (zoom in)** — `KEY_G`
- **Functional self-inspection** — console command:

  ```
  dbg-quickLook
  ```

- **Functional free look** — `KEY_LALT`
- **Functional delay system** — console command:

  ```
  delay "duration" "text"
  ```

  Lua:

  ```lua
  octolib.delay.add(time, text)
  ```

---

## Octolib.notify

Lua:

```lua
-- CLIENT
octolib.notify.show(type, text)

-- SERVER
octolib.notify.send(ply, type, text)
octolib.notify.sendAll(type, text)
```
