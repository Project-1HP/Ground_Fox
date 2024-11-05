# #!/bin/bash
# # NOTE: change the value of backend/.env MFOX_APP_INSTALLED=false before running this
docker-compose exec -u daemon app php artisan db:wipe --force
docker-compose exec -u daemon app rm -f composer.lock
docker-compose exec -u daemon app composer install
docker-compose exec -u daemon app composer metafox:install