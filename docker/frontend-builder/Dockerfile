ARG NODE_VERSION=18.17

FROM node:${NODE_VERSION}
# Add after the initial FROM statement
RUN yarn add ethers crypto-js @ravencoin/raven-js

# setup docker in docker
RUN useradd -ms /bin/bash builder
USER builder

WORKDIR /app

RUN mkdir -p /app/dist

RUN yarn install --network-timeout=100000

CMD ["yarn", "bundle"]
