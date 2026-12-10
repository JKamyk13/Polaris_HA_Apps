ARG BUILD_FROM
FROM ${BUILD_FROM}

# Store the SQLite database and uploaded files in Home Assistant's persistent add-on storage.
ENV NODE_ENV=production \
    SERVER_PORT=4000 \
    MEDIA_PATH=/addon_configs/fdm_monster/media \
    DATABASE_PATH=/addon_configs/fdm_monster/database \
    DATABASE_FILE=fdm-monster.sqlite

# Keep the upstream image's entrypoint and application startup behavior.
