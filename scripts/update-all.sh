#!/bin/bash
cd infrastructure && docker-compose pull && docker-compose up -d && cd ..
cd torrent-stack && docker-compose pull && docker-compose up -d && cd ..
cd media-stack && docker-compose pull && docker-compose up -d && cd ..
echo "All services updated!"