.PHONY: init

## init	:	Initialize the project
init: init-env
	@if [ ! -f /usr/local/bin/mkcert ]; then \
		echo "Installing mkcert..."; \
		./certs/bin/install-mkcert; \
	else \
		echo "mkcert already installed. Skipping..."; \
	fi
	@if [ ! -f ./certs/docker.localhost.server.key ]; then \
		echo "Generating certificates..."; \
		cd ./certs/; ./bin/generate-certificates; cd -; \
	else \
		echo "Certificates already exist. Skipping..."; \
	fi
	@if [ ! -f ./dynamic/customize.yml ]; then \
		echo "Creating dynamic/customize.yml from dynamic-example/tls-local.yml..."; \
		cp ./dynamic-examples/tls-local.yml ./dynamic/customize.yml; \
	else \
		echo "dynamic/customize.yml already exists. Skipping..."; \
	fi
