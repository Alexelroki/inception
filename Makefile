NAME = inception
COMPOSE = docker compose -f ./srcs/docker-compose.yml --env-file ./srcs/.env
DATA_PATH = /home/albarrei/data

all: up

up:
	@mkdir -p $(DATA_PATH)/db $(DATA_PATH)/wordpress
	$(COMPOSE) up -d --build

down:
	$(COMPOSE) down

stop:
	$(COMPOSE) stop

start:
	$(COMPOSE) start

clean:
	$(COMPOSE) down --rmi all --volumes --remove-orphans

fclean: clean
	sudo rm -rf $(DATA_PATH)/db/* $(DATA_PATH)/wordpress/*
	docker system prune -af

re: fclean all

.PHONY: all up down stop start clean fclean re
