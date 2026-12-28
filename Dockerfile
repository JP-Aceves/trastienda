FROM python:3.14-slim
ENV PYTHONUNBUFFERED=1 PIP_DISABLE_PIP_VERSION_CHECK=1
WORKDIR /app
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt
COPY servidor/trastienda.pyz /app/trastienda.pyz
RUN printf '#!/bin/sh\nexec python /app/trastienda.pyz "$@"\n' > /usr/local/bin/trastienda && chmod +x /usr/local/bin/trastienda
CMD ["trastienda", "servir"]
