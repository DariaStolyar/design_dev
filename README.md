## Лабораторная работа 5 — Jenkins

### Запуск

Из корня репозитория:

```bash
mkdir -p .lab
test -f .lab/deploy || ssh-keygen -q -t ed25519 -N '' -f .lab/deploy
touch .lab/known_hosts
docker compose up -d --build
```

После запуска SSH на хосте сохраните его ключ:

```bash
docker compose exec -T host cat /etc/ssh/ssh_host_ed25519_key.pub | awk '{print "host", $1, $2}' > .lab/known_hosts
```

При первом запуске:

1. [Nexus](http://localhost:8081) — войдите как `admin` с паролем из `docker compose exec nexus cat /nexus-data/admin.password`. Завершите мастер настройки и создайте репозиторий `health-app` типа `raw (hosted)`.
2. [SonarQube](http://localhost:9000) — войдите с `admin/admin`, создайте проект `health-app` и выпустите для него **Project Analysis Token**.
3. [Jenkins](http://localhost:8085) — начальный пароль выдаёт `docker compose exec jenkins cat /var/jenkins_home/secrets/initialAdminPassword`. В **Tools** добавьте Allure Commandline 2 с автоматической установкой. В **Credentials** добавьте:
   - `nexus_cred` — логин и пароль Nexus с правами записи и чтения в `health-app`;
   - `sonar_token` — токен SonarQube (Secret text);
   - `deploy_key` — SSH-ключ пользователя `deploy` из файла `.lab/deploy`.
4. Создайте две задачи **Pipeline script from SCM → Git** из ветки `*/lab5` этого репозитория: `health-deploy` с файлом `Jenkinsfile.deploy` и строковым параметром `VERSION`, затем `health-build` с файлом `Jenkinsfile.build`. Для их совместного запуска нужны два исполнителя Jenkins.

В Jenkins нажмите **health-build → Build Now**. После сборки деплой запустится автоматически.
