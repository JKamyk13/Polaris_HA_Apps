ARG BUILD_FROM
FROM ghcr.io/astral-sh/uv:0.13.14 AS uv
FROM ${BUILD_FROM} AS python-builder

COPY --from=uv /uv /usr/local/bin/uv
ENV UV_PYTHON_INSTALL_DIR=/opt/uv-python
RUN uv python install 3.11.18 && \
    uv venv --python 3.11.18 /opt/ytdl-python && \
    uv pip install --python /opt/ytdl-python/bin/python pycryptodomex

FROM ${BUILD_FROM}
COPY --from=python-builder /opt/uv-python /opt/uv-python
COPY --from=python-builder /opt/ytdl-python /opt/ytdl-python
ENV PATH="/opt/ytdl-python/bin:${PATH}"
COPY run.sh /run.sh
RUN chmod +x /run.sh
ENTRYPOINT ["/run.sh"]
CMD ["npm", "start"]
