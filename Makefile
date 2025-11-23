.DEFAULT_GOAL := build

build:
	docker run --mount type=bind,source="$(pwd)"/private-build-plans.toml,target=/private-build-plans.toml,readonly iosevka-build
	docker exec iosevka-build npm run build -- ttf::IosevkaCustom
	docker stop iosevka-build

build-docker:
	docker build -t iosevka-build:latest .
