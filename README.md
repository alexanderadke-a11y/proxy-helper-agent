# Мастер подключений (Proxy Helper Agent)

[English](./README.en.md) | Русский

Агент-инструкция, которая превращает любого AI-агента с доступом к shell
(GitHub Copilot, Claude Code, Codex, Cursor, DeepSeek Harness) в помощника по настройке
личного прокси/VPN на **собственном сервере** пользователя:

`VPS за рубежом → Xray Reality на сервере → клиент v2rayN → резервный SSH-туннель → раздельная маршрутизация → прокси для инструментов агента`

> English: an agent playbook that turns any shell-enabled coding agent into a personal-proxy setup wizard:
> your own VPS → Xray Reality server → v2rayN client → SSH fallback tunnel → split routing → proxy for the agent tooling.

## Что внутри

| Файл | Для кого |
|---|---|
| [`AGENTS.md`](./AGENTS.md) | GitHub Copilot, Codex, Cursor и другие агенты, читающие AGENTS.md |
| [`CLAUDE.md`](./CLAUDE.md) | Claude Code (просто ссылается на AGENTS.md) |
| [`dsh-preset/`](./dsh-preset) | DeepSeek Harness: устанавливаемый пресет-бандл «Мастер подключений» |
| [`templates/`](./templates) | Скрипты-заготовки: установка Xray на сервере, SSH-туннель с автоперезапуском, скрытый автозапуск (VBS) |

## Как использовать

### В GitHub Copilot / Codex / Cursor

1. Добавь этот репозиторий в свой проект (или скопируй `AGENTS.md` в корень).
2. Напиши агенту: «настрой мне доступ к зарубежным сайтам через свой сервер».

### В Claude Code

Скопируй `AGENTS.md` в проект как `CLAUDE.md` (или добавь строку `@AGENTS.md` в свой CLAUDE.md).

### В DeepSeek Harness

1. **Плагины → Установить бандл** → укажи папку `dsh-preset/` (или попроси агента: «установи бандл из папки <путь>»).
2. В новой сессии выбери пресет **«Мастер подключений»**.
3. Напиши: «настрой мне доступ через свой сервер».

## Что понадобится от человека

- **Свой VPS за рубежом** (обычно от ~€3/мес; оплата из РФ чаще всего криптой) — агент подскажет критерии выбора.
- Или уже купленная VPN/V2Ray-подписка со ссылкой-подпиской.
- 20–40 минут времени на настройку.

## Важно

- Агент работает **только с сервером/подпиской самого пользователя** и не ищет «бесплатные» чужие конфиги (это небезопасно).
- Соответствие законам своей страны — ответственность пользователя; агент настраивает личный сервер для работы и личных нужд.
- Никакие чужие ключи и пароли в репозиторий не вшиты — всё генерируется заново при каждой настройке.

## Лицензия

[MIT](./LICENSE)

---

[![](https://img.shields.io/badge/powered_by-dsh-4D6BFE?style=flat-square&logo=deepseek&logoColor=white)](https://github.com/deepseek-ai/deepseek-harness)
