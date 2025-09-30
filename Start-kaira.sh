#!/bin/bash
# Luo hakemistot testnetille
mkdir -p ~/.kaira/testnet

# Luo konfiguraatio
cat > ~/.kaira/testnet/kaira.conf <<EOL
testnet=1
rpcuser=kairarpc
rpcpassword=salainen123
rpcport=18332
server=1
listen=1
maxconnections=8
EOL

# Käännä projekti
mkdir -p build && cd build
cmake ..
make -j$(nproc)

# Käynnistä daemon
./kairad -datadir=~/.kaira/testnet -daemon

# Näytä status
./kairacli -datadir=~/.kaira/testnet getblockcount
