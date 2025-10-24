create-project:
	@make build
	@make up
	docker compose exec app composer create-project --prefer-dist laravel/laravel .
	docker compose exec app php artisan key:generate
	docker compose exec app chmod -R 777 storage bootstrap/cache
	@make fresh
build:
	docker compose build
up:
	docker compose up --detach
stop:
	docker compose stop
down:
	docker compose down --remove-orphans
down-v:
	docker compose down --remove-orphans --volumes
restart:
	@make down
	@make up
fresh:
	docker compose exec app php artisan migrate:fresh --seed