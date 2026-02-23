#!/bin/bash

if [ -z "$1" ]; then
  echo "Uso: ./confirm-email.sh seu_email@example.com"
  exit 1
fi

EMAIL=$1

docker compose -f ~/personal/docker-composes/chatwoot/docker-compose.yml exec -T chatwoot bundle exec rails runner "User.find_by(email: '$EMAIL').update(confirmed_at: Time.current)" && echo "Email $EMAIL confirmado com sucesso!"
