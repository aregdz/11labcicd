# Лабораторная работа № 11. Стратегия Rolling Update

**Выполнил:** Джараян Арег. **Вариант:** базовый № 10 — Kind (Kubernetes), Python (FastAPI), 3 реплики, maxSurge=1, maxUnavailable=1.

## Что сделано

Приложение на Python/FastAPI отвечает по адресам `/` и `/health`, сообщая номер версии.

GitHub Actions автоматически:
1. Запускает три модульных теста.
2. Создаёт временный Kubernetes-кластер Kind.
3. Собирает и загружает в кластер образы `lab11:v1` и `lab11:v2`.
4. Запускает три экземпляра версии `v1` и проверяет `/health`.
5. Выполняет последовательное обновление на `v2` с `maxSurge=1`, `maxUnavailable=1`, журналом доступных реплик и smoke-тестом.
6. Пытается обновить сервис на отсутствующий образ `v3-missing`, выявляет неуспешное обновление и выполняет `kubectl rollout undo`.
7. Проверяет, что сервис вернулся к `v2`; сохраняет `rolling-update-report` в артефактах запуска.

## Запуск и проверка

[Открыть GitHub Actions](https://github.com/aregdz/11labcicd/actions)

Основные команды: `kubectl apply -f k8s/deployment.yaml`, `kubectl set image deployment/lab11 web=lab11:v2`, `kubectl rollout status deployment/lab11`, `kubectl rollout undo deployment/lab11`.

Кластер Kind создаётся на временном GitHub runner. После выполнения workflow он удаляется вместе с виртуальной машиной; постоянного публичного адреса нет.
