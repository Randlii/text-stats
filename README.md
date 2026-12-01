# text-stats

Небольшая консольная утилита на Java 17: считает строки, слова, символы и самые частые
слова в текстовом файле. Используется как учебный проект для настройки CI/CD в GitHub Actions.

```bash
mvn clean verify
java -jar target/text-stats-1.0.0.jar README.md 5
```

Пайплайн `.github/workflows/ci-cd.yml` на каждый push и pull request в `main`
собирает проект, запускает тесты, кэширует зависимости Maven и сохраняет jar как артефакт.


## Запуск опубликованного Docker-образа

Образ опубликован в публичном GitHub Container Registry.

```bash
IMAGE=ghcr.io/randlii/text-stats:sha-a1c9ab03637c98e12f8da9054c6a8e994dcfeec4
docker pull "$IMAGE"
printf 'apple banana apple\nbanana pear\n' > sample.txt
docker run --rm --mount "type=bind,source=$PWD/sample.txt,target=/data/sample.txt,readonly" "$IMAGE" /data/sample.txt 3
```

Ожидаемый результат: 2 строки, 5 слов, 31 символ и 3 уникальных слова.

[Успешная сборка, публикация и проверка запуска](https://github.com/Randlii/text-stats/actions/runs/46698204035).
