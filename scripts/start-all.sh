#!/bin/bash
cd infrastructure && docker-compose up -d && cd ..
cd torrent-stack && docker-compose up -d && cd ..
cd media-stack && docker-compose up -d && cd ..
echo "All services started!"