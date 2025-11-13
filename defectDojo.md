# 1. Get the latest stable release
git clone -b release/2.40.1 https://github.com/DefectDojo/django-DefectDojo.git
cd django-DefectDojo

# 2. Build & start (MySQL + RabbitMQ flavour)
./dc-build.sh
./dc-up-d.sh mysql-rabbitmq

# 3. Wait ~2-3 min until the initializer finishes
docker-compose logs -f initializer | grep "Admin password:"
# →  Admin password: xXxXxXxXxXxX  (copy it)