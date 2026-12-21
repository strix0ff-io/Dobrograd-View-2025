[English](README.md) | **Русский**

# 🧩 Dbg-View-2025

---

## ⚙️ Возможности

- **Рабочий режим фокусировки (приближение)** — `KEY_G`
- **Рабочий осмотр себя** — консольная команда:

  ```
  dbg-quickLook
  ```

- **Рабочий свободный обзор** — `KEY_LALT`
- **Рабочая система задержек (delay)** — консольная команда:

  ```
  delay "длительность" "текст"
  ```

  Lua:

  ```lua
  octolib.delay.add(time, text)
  ```

---

## Octolib.notify

Lua:

```lua
-- КЛИЕНТ
octolib.notify.show(type, text)

-- СЕРВЕР
octolib.notify.send(ply, type, text)
octolib.notify.sendAll(type, text)
```
