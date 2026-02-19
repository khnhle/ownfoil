#!/bin/bash
cd infrastructure && docker-compose down && cd ..
cd torrent-stack && docker-compose down && cd ..
cd media-stack && docker-compose down && cd ..
echo "All services stopped!"