# 1. Пункты ДЗ

- В файле workspace.dsl - С4 диаграмма микросервисной архитектуры маркетплейса
- В директории users_service - код сервиса, который возвращает 200 в /health
- В файле DOMAINS.md - разделение архитектуры на домены
- В файле MONOLITH.md - альтернативная монолитная архитектура

# 2. Запуск проекта в докере

## Установка докера

### macOS
```bash
brew install colima docker docker-compose
colima start
```

## Запуск сервиса

### Сборка образа
```bash
docker build -t users-service:latest ./users-service
```

### Запуск контейнера
```bash
docker run -d --name users-service -p 8000:8000 users-service:latest
```

## Прочее

### Остановка контейнера
```bash
docker stop users-service
```

### Healthcheck

```bash
curl http://localhost:8000/health
```

### Пересборка после изменений

```bash
docker stop users-service && docker rm users-service
docker build -t users-service:latest ./users-service
docker run -d --name users-service -p 8000:8000 users-service:latest