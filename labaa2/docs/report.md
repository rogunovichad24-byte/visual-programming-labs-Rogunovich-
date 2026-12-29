# Лабораторная работа № 2 · Node-RED

**Рогунович Анастасия Дмитриевна · группа 241**

## Запуск

Установка через npm. Node-RED 4.1.20, Node.js 24.24.0, Dashboard 3.6.6.

![Версии из журнала запуска](../screenshots/00-versions.png)

[Фрагменты вывода Debug](debug.txt) · [Проверки функций](../check.cjs)

При проверке внешний GET вернул 200, локальный MQTT получил опубликованное значение, а после перезапуска в журнале сохранились предыдущие записи. Для повторного запуска в отдельной папке установить зависимости и запустить редактор.

```powershell
npm install node-red@4 node-red-dashboard node-red-contrib-telegrambot
npx node-red --userDir .
```

В [редакторе](http://127.0.0.1:1880/) выбрать Import, загрузить нужный JSON из flows и нажать Deploy. Для проверки MQTT с публичным брокером учитывать, что топик открыт другим подписчикам.

## Примеры запросов к ИИ

1. Рассчитай сумму неотрицательных чисел массива в Function и добавь объект статистики.
2. Составь шаблон Mustache для имени и группы.
3. Как отличить ошибку формата id от отсутствующей записи в HTTP API?

## Потоки

### 01 · Первое сообщение · Rogunovich 241

Inject каждые 5 секунд передаёт Rogunovich 241 в Debug. Вывод полного сообщения позволяет увидеть topic и _msgid.

[JSON потока](../flows/flow-01-inject-debug.json)

![01-inject-debug](../screenshots/01-inject-debug.png)


### 02 · Сумма без отрицательных · Rogunovich 241

Function перебирает массив [12, −3, 15]. Отрицательное значение не входит в сумму. В payload получается 27, а в stats сохраняются количество элементов и сумма.

[JSON потока](../flows/flow-02-function.json)

![02-function](../screenshots/02-function.png)


### 03 · Контроль порога · Rogunovich 241

Две кнопки передают разные массивы. Switch направляет сумму 27 в верхний выход, а 9 в нижний. Граничное значение 20 идёт наверх.

[JSON потока](../flows/flow-03-switch.json)

![03-switch](../screenshots/03-switch.png)


### 04 · Поля сообщения · Rogunovich 241

Change задаёт topic, записывает текущее время в timestamp и заменяет payload. Исходный идентификатор сообщения сохраняется.

[JSON потока](../flows/flow-04-change.json)

![04-change](../screenshots/04-change.png)


### 05 · Шаблон Mustache · Rogunovich 241

Mustache подставляет имя и группу из объекта в строку «Привет, Nastya Rogunovich! Группа 241.».

[JSON потока](../flows/flow-05-template.json)

![05-template](../screenshots/05-template.png)


### 06 · Внешний запрос · Rogunovich 241

HTTP Request выполняет GET к https://registry.npmjs.org/node-red/latest и запрашивает разбор ответа в объект. В Debug можно проверить statusCode и payload.version.

[JSON потока](../flows/flow-06-http-request.json)

![06-http-request](../screenshots/06-http-request.png)


### 07 · Обмен MQTT · Rogunovich 241

Публикация и подписка используют student/Rogunovich/lab2/temperature241. Раз в 5 секунд Function выбирает число от 18 до 28. MQTT Out передаёт его брокеру, MQTT In получает значение по подписке. В JSON задан broker.hivemq.com:1883. Для локальной проверки адрес заменён на 127.0.0.1:18841.

[JSON потока](../flows/flow-07-mqtt.json)

![07-mqtt](../screenshots/07-mqtt.png)


### 08 · HTTP API · Rogunovich 241

Три пары HTTP In и HTTP Response обслуживают текст, профиль и поиск по номеру. [Запросы и коды ответа](api.md).

[JSON потока](../flows/flow-08-endpoints.json)

![08-api-1](../screenshots/08-api-1.png)

![08-api-2](../screenshots/08-api-2.png)

![08-api-3](../screenshots/08-api-3.png)

![08-api-4](../screenshots/08-api-4.png)

![08-api-5](../screenshots/08-api-5.png)

![08-endpoints](../screenshots/08-endpoints.png)


### 09 · Температура · Rogunovich 241

Один выход Function соединён с двумя виджетами. Gauge показывает последнее измерение, а Chart сохраняет историю за час. [Панель](http://127.0.0.1:1880/ui/).

[JSON потока](../flows/flow-09-dashboard.json)

![09-dashboard](../screenshots/09-dashboard.png)

![09-ui](../screenshots/09-ui.png)


### 10 · Telegram · Rogunovich 241

Telegram Receiver передаёт сообщение в Function. Команда /start выводит подсказку, /info возвращает ФИО и группу, другой текст повторяется. Sender использует исходный chatId. Обработчик проверен на тестовых сообщениях. Для живого чата нужен бот tvl_lab2_rogunovich_bot и токен BotFather в конфигурации Telegram. Токен в архив не включён.

[JSON потока](../flows/flow-10-telegram.json)

![10-telegram](../screenshots/10-telegram.png)


### 11 · Файловый журнал · Rogunovich 241

Верхняя кнопка добавляет дату и подпись в rogunovich-241.txt в рабочей папке процесса. Нижняя читает весь файл в UTF-8. Чтобы проверить сохранность, записать строку и после перезапуска из той же папки нажать «Прочитать».

[JSON потока](../flows/flow-11-files.json)

![11-files](../screenshots/11-files.png)


### 12 · Счётчик · Rogunovich 241

flow.get получает прошлое значение count или ноль. После увеличения flow.set записывает результат. Три нажатия дают 1, 2 и 3. При хранении в памяти перезапуск сбрасывает счётчик.

[JSON потока](../flows/flow-12-context.json)

![12-context](../screenshots/12-context.png)

## Вывод

Для простого изменения полей достаточно Change. Function пригодилась там, где результат зависит от нескольких условий. Разница между контекстом и файлом видна после перезапуска. Счётчик начинается заново, а журнал можно прочитать повторно.
