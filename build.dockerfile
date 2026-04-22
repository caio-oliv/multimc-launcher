FROM docker.io/library/debian:13.4-slim as builder

RUN apt update \
	&& apt upgrade --yes \
	&& apt install --yes build-essential libgl1-mesa-dev qttools5-dev libqt5svg5-dev openjdk-21-jdk zlib1g-dev cmake

RUN useradd --create-home --user-group --uid 1000 multimc

USER multimc:multimc

WORKDIR /home/multimc/MultiMC

RUN mkdir build install

COPY --chown=multimc:multimc ./ ./project

WORKDIR /home/multimc/MultiMC/build

RUN cmake -DCMAKE_INSTALL_PREFIX=../install ../project

RUN make -j8 install


FROM scratch AS export

COPY --from=builder /home/multimc/MultiMC/install /


FROM docker.io/library/debian:13.4-slim AS runner

RUN useradd --create-home --user-group --uid 1000 multimc

USER multimc:multimc

WORKDIR /home/multimc

COPY --from=builder --chown=multimc:multimc /home/multimc/MultiMC/install ./

CMD bash
