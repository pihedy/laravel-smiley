#!/bin/sh
set -e
cd /app

if [ ! -f .env ]; then
    cp .env.example .env
fi

bash ./😁tisan build
bash ./😁tisan migrate --seed

exec bash ./😁tisan serve
