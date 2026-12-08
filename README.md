# Minecraft Java em Docker

O projeto usa o servidor Java Edition 26.3 baixado da Mojang durante o build e verificado por SHA-256, com Java 25. O contêiner pode usar até 8 GiB de RAM e 4 CPUs. O heap do Java começa com 4 GiB e pode crescer até 6 GiB, deixando margem para memória nativa e cache.

## Iniciar e jogar

O arquivo `app/eula.txt` conserva a opção de aceite presente no Dockerfile original. Confira a [EULA do Minecraft](https://www.minecraft.net/eula) antes de iniciar.

```sh
docker compose up -d --build
docker compose logs -f minecraft
```

Quando aparecer `Done`, abra o Minecraft Java 26.3 e selecione **Multijogador → Adicionar servidor**. Use `localhost:25565` no host do Docker ou o IP do host do Docker na rede local seguido de `:25565` em outro dispositivo. Ctrl+C encerra o acompanhamento dos logs.

## Configuração e dados

Para ajustar o jogo, execute `docker compose stop`, edite `app/server.properties` e execute `docker compose up -d --build`. O arquivo inicial define sobrevivência, dificuldade fácil, autenticação online e até 4 jogadores, com distâncias de visão e simulação de 10 chunks. A porta publicada é TCP 25565.

O volume nomeado `world-data` guarda o mundo e os dados dos jogadores. Use `docker compose down` para desligar e `docker compose up -d` para retomar. A opção `down -v` apaga o volume e o mundo.

## Imagem no GitLab

O job `build-image` constrói a imagem e publica no Container Registry do projeto com a tag do SHA completo do commit. Consulte **Build → Pipelines** para acompanhar o build e **Deploy → Container Registry** para localizar a imagem.
