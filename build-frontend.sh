#!/bin/bash
# export FE build environments
docker-compose exec -u daemon app php artisan frontend:env
mv -f ./backend/storage/framework/frontend.env ./frontend/app/.env # TODO: map docker volume

# Option 1: build using builder
docker-compose run builder yarn bundle

# Option 2: build using yarn
# cd frontend
# yarn bundle
# cd ../

if [[ -d ./frontend/app/dist ]] 
then
    rm -rf ./public_html/*
    cp -rf ./frontend/app/dist/* ./public_html/
fi