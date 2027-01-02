# Build stage
ARG PYTHON_VERSION=3.8
FROM python:${PYTHON_VERSION} AS build
WORKDIR /app

COPY requirements.txt .
RUN python -m venv venv && \
    /app/venv/bin/pip install --upgrade pip && \
    /app/venv/bin/pip install -r requirements.txt

# Runtime stage
FROM python:${PYTHON_VERSION}-slim
WORKDIR /app

# Set environment variables
ENV PATH="/app/venv/bin:$PATH" \
    PYTHONUNBUFFERED=1

COPY . .
COPY --from=build /app/venv /app/venv

RUN python manage.py migrate

EXPOSE 8080

CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]