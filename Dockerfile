FROM cm2network/steamcmd:latest

RUN apt update && apt install

WORKDIR /home/steam/steamcmd

RUN ./steamcmd.sh +login anonymous +force_install_dir /home/steam/satisfactory/ +app_update 1690800 validate +quit

WORKDIR /home/steam/satisfactory

CMD ["./FactoryServer.sh"]