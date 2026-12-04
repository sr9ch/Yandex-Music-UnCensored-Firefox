# Изменения

## 0.4.8.1 — Firefox-порт

- Порортировано оригинальное расширение 0.4.8 на Firefox Manifest V3.
- `background.service_worker` заменён на `background.scripts` — Firefox не поддерживает service worker в расширениях.
- Удалены Chrome-only разрешения `tabCapture` и `offscreen`.
- Захват звука вкладки и спектр отключены: в Firefox нет `tabCapture`/`offscreen`. Кнопка «Подключить звук» отключена с пояснением.
- Добавлены `browser_specific_settings.gecko.id`, минимальная версия Firefox 140 и декларация `data_collection_permissions: none`.
- Добавлены сборка, линт и инструкция по подписи через AMO.
