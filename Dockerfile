ARG PYTHON_VERSION=3.8

# ----- Build stage -----
FROM python:${PYTHON_VERSION} AS base
WORKDIR /app

# Install dependencies
COPY requirements.txt .

# Setup venv
RUN python -m venv /opt/venv && \
    /opt/venv/bin/pip install --no-cache-dir -r requirements.txt


# ----- Runtime stage -----
FROM python:${PYTHON_VERSION}-slim
WORKDIR /app

ENV APP_ENV="Development" \
    PYTHONUNBUFFERED=1 \
    PATH="/opt/venv/bin:$PATH"

COPY --from=base /opt/venv /opt/venv
COPY . .

RUN python manage.py migrate

EXPOSE 8080

CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]