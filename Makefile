.PHONY: dev prod build-dev build-prod clean-dev clean-prod

# Development environment
dev:
	docker-compose -f docker-compose.dev.yml up --build

build-dev:
	docker-compose -f docker-compose.dev.yml build

clean-dev:
	docker-compose -f docker-compose.dev.yml down -v

# Production environment
prod:
	docker-compose up --build

build-prod:
	docker-compose build

clean-prod:
	docker-compose down -v

# General clean
clean: clean-dev clean-prod