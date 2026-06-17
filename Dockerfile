FROM steamcmd/steamcmd:latest

ARG DEBIAN_FRONTEND=noninteractive

RUN apt-get update && apt-get install -y xmlstarlet && apt-get clean

WORKDIR /opt/barotrauma

# fix missing configuration
RUN steamcmd +login anonymous +quit
RUN steamcmd +force_install_dir "/opt/barotrauma" +login anonymous +app_update 1026340 validate +quit

RUN mkdir -p '/root/.local/share/Daedalic Entertainment GmbH/Barotrauma'

RUN timeout 10 ./DedicatedServer || exit 0 # create config files

ENV LANGUAGE=
ENV SERVER_NAME=
ENV MAX_PLAYERS=
ENV GAME_PORT=
ENV QUERY_PORT=
ENV PASSWORD=
ENV IS_PUBLIC=
ENV OWNER_STEAMNAME=
ENV OWNER_STEAMID=

ADD docker-entrypoint.sh /docker-entrypoint.sh

VOLUME [ "/data" ]

ENTRYPOINT [ "/docker-entrypoint.sh" ]

CMD [ "./DedicatedServer" ]
