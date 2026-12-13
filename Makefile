
install:
	make build
	make composer-install
	make npm-install
	@if [ ! -f .env ]; then cp .env.example .env; fi

npm-install:
	docker run --rm -it -v $(shell pwd)/resources/frontend:/app -w /app --user $(shell id -u):$(shell id -g) node:21.6-alpine npm install

composer-install:
	docker run --rm -it -v $(shell pwd):/app -w /app --user $(shell id -u):$(shell id -g) -e COMPOSER_HOME=/tmp/composer --entrypoint composer auth-microservice:latest install --no-ansi

build:
	docker buildx build --pull -t auth-microservice:latest .

start:
	USER_ID=${shell id -u} GROUP_ID=${shell id -g} docker compose up -d

stop:
	USER_ID=${shell id -u} GROUP_ID=${shell id -g} docker compose down

test:
	docker exec -it --user $(shell id -u):$(shell id -g) -w /var/www/api auth ./vendor/bin/phpunit --testdox

bash:
	docker exec  --user $(shell id -u):$(shell id -g) -it auth /bin/bash
