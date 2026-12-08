FROM eclipse-temurin:25-jre
WORKDIR /data
ADD --checksum=sha256:d052f14d7a173734fba553711e5b570162e2f2a313267ee31a21b975a679be64 https://piston-data.mojang.com/v1/objects/33680f5f2ac32864d6d7cf5e56a705fdb3e05f4c/server.jar /opt/minecraft/server.jar
COPY app/server.properties app/eula.txt /opt/minecraft/
ENTRYPOINT ["sh", "-ec", "cp /opt/minecraft/server.properties /opt/minecraft/eula.txt /data/ && exec \"$@\"", "--"]
EXPOSE 25565
CMD ["java", "-Xms4G", "-Xmx6G", "-jar", "/opt/minecraft/server.jar", "nogui"]
