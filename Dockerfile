FROM cm2network/steamcmd:latest

WORKDIR /home/steam/steamcmd

RUN ./steamcmd.sh +force_install_dir /home/steam/satisfactory/ +login anonymous +app_update 1690800 validate +quit

WORKDIR /home/steam/satisfactory

CMD ["./FactoryServer.sh"]
