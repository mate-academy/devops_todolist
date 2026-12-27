ARG PYTHON_VERSION=3.11

# Build stage
FROM python:${PYTHON_VERSION} AS base
WORKDIR /app
COPY . .

# Run stage
FROM python:${PYTHON_VERSION}-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1
COPY --from=base /app .
RUN pip install --no-cache-dir -r requirements.txt && \
    python manage.py migrate
EXPOSE 8080
CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]
