# Отчёт по лабораторной работе №2: Node-RED

## Студент
- ФИО: Rogunovich
- Группа: [укажи свою группу]

## Способ установки
Docker Desktop, образ nodered/node-red:latest

## Версии
- Node-RED: v5.0.10
- Node.js: v24.22.3
- ОС: Windows (WSL2)

## Запуск контейнера
docker run -it -p 1880:1880 -v C:\node-red-data:/data --name mynodered nodered/node-red

## Выполненные задания
- [x] 1. Установка и запуск Node-RED
- [x] 2.1. Inject → Debug
Собран поток inject → debug.

- **inject:** msg.payload = "Rogunovich" (string), msg.topic = "lab2/Rogunovich/basic", Repeat = interval 5 секунд
- **debug:** Output = complete msg object (видны topic и _msgid)
- **Файл:** [flow-01-inject-debug.json](../flows/flow-01-inject-debug.json)
- **Скриншот:**

  ![01-inject-debug](../screenshots/01-inject-debug.png)
- [x] 2.2. Function node
Собран поток inject → function → debug.
- inject передаёт число (тип number).
- function node содержит JS-код с использованием let, const, if/else, цикла for, массива и объекта.
- Код вычисляет средний балл студента Rogunovich и определяет уровень (отличник/хорошист/троечник).
- Возвращает объект с полем payload.
- Файл: flows/flow-02-function.json
- Скриншот:

  ![02-function](../screenshots/02-function.png)
- [ ] 2.3. Switch node
- [ ] 2.4. Change / Set node
- [ ] 2.5. Template node
- [ ] 2.6. HTTP Request node
- [ ] 2.7. MQTT
- [ ] 2.8. GET-эндпоинты
- [ ] 2.9. Dashboard
- [ ] 2.10. Telegram-бот
- [ ] 2.11. Чтение/запись файла
- [ ] 2.12. Контекст

## Выводы
[Напишешь в конце работы]
