# Build stage
ARG PYTHON_VERSION=3.11

FROM python:${PYTHON_VERSION} AS build

WORKDIR /app

COPY . .

# Run stage
FROM python:${PYTHON_VERSION}-slim AS run

WORKDIR /app

ENV PYTHONUNBUFFERED=1

COPY --from=build /app .

RUN pip install --no-cache-dir -r requirements.txt

RUN python manage.py migrate

EXPOSE 8080

CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]