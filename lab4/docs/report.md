\# Отчёт по лабораторной работе №4: n8n



\## Студент

\- ФИО: Рогунович Анастасия Дмитриевна

\- Группа: СДП-УИР-241



\## Способ установки

Docker Desktop, образ n8nio/n8n



\## Версии

\- n8n: 3.5.4

\- ОС: Windows 11



\## Запуск контейнера

docker run -it -p 5678:5678 -v C:\\n8n-data:/home/node/.n8n -v C:\\n8n-data:/data --name myn8n n8nio/n8n



\## Выполненные задания

\- \[x] 1. Установка и запуск n8n

\- \[x] 2.1. Manual Trigger → Set → Code
## 2.1. Manual Trigger → Set → Code
Собран workflow Manual Trigger → Set → Code.
- Manual Trigger (When clicking 'Execute workflow'): запускает workflow вручную.
- Set (Edit Fields): задаёт payload = "Rogunovich", topic = "lab4/Rogunovich/basic".
- Code (JavaScript): получает данные из Set, выводит в консоль, возвращает объект с полями message, payload, topic.
- Файл: flows/flow-01-manual-set.json
- Скриншот:

  ![02-manual-set-code](../screenshots/02-manual-set-code.png)

\- \[x] 2.2. Code node
## 2.2. Code node
Собран workflow Manual Trigger → Code → NoOp.
- Manual Trigger: запускает workflow вручную.
- Code (JavaScript): использует let, const, if/else, цикл for, массив и объект. Вычисляет средний балл студента Rogunovich и определяет уровень (отличник/хорошист/троечник). Возвращает объект с полем payload.
- NoOp: пустая нода, пропускает данные дальше.
- Файл: flows/flow-02-code.json
- Скриншот:

  ![03-code](../screenshots/03-code.png)
  
\- \[ ] 2.3. IF node

\- \[ ] 2.4. Set node

\- \[ ] 2.5. HTTP Request node

\- \[ ] 2.6. Schedule Trigger

\- \[ ] 3. Redis: создание и удаление ключа



\## Выводы

\[Напишешь в конце работы]

