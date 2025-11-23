FROM node:lts-bookworm

# RUN npm install --global ttfautohint

RUN apt install --yes git
RUN git clone --depth 1 https://github.com/be5invis/Iosevka.git /iosevka
WORKDIR /iosevka
RUN npm install

ENTRYPOINT ["/bin/bash"]
