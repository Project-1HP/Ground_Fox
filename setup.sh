#!/bin/sh

# checkout backend
if [ ! -d backend ]; then
  git clone git@github.com:metafoxapp/metafox-framework-backend.git backend
fi

# checkout frontend
if [ ! -d frontend ]; then
  git clone git@github.com:metafoxapp/metafox-framework-frontend.git frontend
fi

# copy env files
if [ ! -f ".env" ]; then
  cp ".env.example" .env
fi

if [ ! -f "backend/.env" ]; then
  cp "backend/.env.example" backend/.env
fi

# copy docker-compose file
if [ ! -f "docker-compose.yml" ]; then
  cp "docker-compose.example.yml" docker-compose.yml
fi

# init static frontend directory
if [ ! -d "public_html" ]; then
  mkdir public_html
fi