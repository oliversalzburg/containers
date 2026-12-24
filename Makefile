all: lidarr nzbget prowlarr qbittorrent radarr sonarr whisparr2 whisparr3

lidarr : .build/lidarr
.build/lidarr : Makefile contexts/lidarr/Dockerfile
	cd contexts/lidarr; podman build \
		--build-arg LIDARR_VERSION=3.1.0.4875 \
		--tag lidarr \
		.
	mkdir --parents $(dir $@)
	touch $@

net-tools : .build/net-tools
.build/net-tools : Makefile contexts/net-tools/Dockerfile
	cd contexts/net-tools; podman build \
		--tag net-tools \
		.
	mkdir --parents $(dir $@)
	touch $@

run-net-tools : net-tools
	podman run --interactive --rm --tty --entrypoint bash \
		net-tools

nzbget : .build/nzbget
.build/nzbget : Makefile contexts/nzbget/Dockerfile
	cd contexts/nzbget; podman build \
		--build-arg NZBGET_VERSION=26.1 \
		--tag nzbget \
		.
	mkdir --parents $(dir $@)
	touch $@
run-nzbget : nzbget
	podman run --interactive --rm --tty --entrypoint bash \
		nzbget

plex : .build/plex
.build/plex : Makefile contexts/plex/Dockerfile
	cd contexts/plex; podman build \
		--tag plex \
		.
	mkdir --parents $(dir $@)
	touch $@
run-plex : plex
	podman run --publish 32400:32400 --interactive --rm --tty --entrypoint bash \
		plex

prowlarr : .build/prowlarr
.build/prowlarr : Makefile contexts/prowlarr/Dockerfile
	cd contexts/prowlarr; podman build \
		--build-arg PROWLARR_VERSION=2.3.5.5327 \
		--tag prowlarr \
		.
	mkdir --parents $(dir $@)
	touch $@

qbittorrent : .build/qbittorrent
.build/qbittorrent : Makefile contexts/qbittorrent/Dockerfile
	cd contexts/qbittorrent; podman build \
		--build-arg QBITTORRENT_VERSION=5.2.3 \
		--tag qbittorrent \
		.
	mkdir --parents $(dir $@)
	touch $@
run-qbittorrent : qbittorrent
	podman run --interactive --rm --tty --entrypoint bash --volume /tmp:/config \
		qbittorrent

radarr : .build/radarr
.build/radarr : Makefile contexts/radarr/Dockerfile
	cd contexts/radarr; podman build \
		--build-arg RADARR_VERSION=7.1.2.11103 \
		--tag radarr \
		.
	mkdir --parents $(dir $@)
	touch $@

sonarr : .build/sonarr
.build/sonarr : Makefile contexts/sonarr/Dockerfile
	cd contexts/sonarr; podman build \
		--build-arg SONARR_VERSION=4.0.17.2952 \
		--tag sonarr \
		.
	mkdir --parents $(dir $@)
	touch $@

whisparr2 : .build/whisparr2
.build/whisparr2 : Makefile contexts/whisparr2/Dockerfile
	cd contexts/whisparr2; podman build \
		--build-arg WHISPARR_VERSION=2.2.0-develop.115 \
		--tag whisparr2 \
		.
	mkdir --parents $(dir $@)
	touch $@
run-whisparr2 : whisparr2
	podman run --interactive --rm --tty --entrypoint bash --volume /tmp:/config \
		whisparr2


whisparr3 : .build/whisparr3
.build/whisparr3 : Makefile contexts/whisparr3/Dockerfile
	cd contexts/whisparr3; podman build \
		--build-arg WHISPARR_VERSION=3.3.7-release.979 \
		--tag whisparr3 \
		.
	mkdir --parents $(dir $@)
	touch $@
run-whisparr3 : whisparr3
	podman run --interactive --rm --tty --entrypoint bash --volume /tmp:/config \
		whisparr3
