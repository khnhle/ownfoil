#!/bin/bash


set -e

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

if [ -f .env ]; then
    source .env
    echo -e "${GREEN}✓ Loaded .env file${NC}"
else
    echo -e "${YELLOW}⚠ No .env file found, using defaults${NC}"
fi

PUID=${PUID:-1000}
PGID=${PGID:-1001}
DATA_PATH=${DATA_PATH:-/mnt/virgoB/games}

echo "🚀 Setting up Docker services..."
echo "User ID: $PUID, Group ID: $PGID"
echo "Data path: $DATA_PATH"

echo -e "\n${YELLOW}Creating config directories...${NC}"
mkdir -p ./config/{flood,rtorrent,syncthing,ownfoil}
mkdir -p ./config/rtorrent/session

sudo chown -R $PUID:$PGID ./config
sudo chmod -R 755 ./config

if [ ! -d "$DATA_PATH" ]; then
    echo -e "${YELLOW}⚠ Data path doesn't exist: $DATA_PATH${NC}"
    echo "Please create it manually or update DATA_PATH in .env"
else
    echo -e "${GREEN}✓ Data path exists: $DATA_PATH${NC}"
fi

if command -v docker-compose &> /dev/null; then
    echo -e "${GREEN}✓ docker-compose is installed${NC}"
else
    echo -e "${YELLOW}⚠ docker-compose not found${NC}"
fi

echo -e "\n${GREEN}🎉 Setup complete!${NC}"
echo -e "\n${YELLOW}Next steps:${NC}"
echo "1. Update .env file if needed"
echo "2. Ensure $DATA_PATH exists and has proper permissions"
echo "3. Run: docker-compose up -d"
echo -e "\n${YELLOW}Service URLs:${NC}"
echo "- Flood: http://localhost:3001"
echo "- Syncthing: http://localhost:8384"
echo "- OwnFoil: http://localhost:8465"