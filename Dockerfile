# Use slim version
ARG PYTHON_VERSION=3.8

# === Build stage
FROM python:${PYTHON_VERSION}-slim AS build
WORKDIR /app
COPY requirements.txt ./
RUN pip install --no-cache-dir --upgrade pip && \
pip install --no-cache-dir --prefix=/install -r requirements.txt

# === Run stage
FROM python:${PYTHON_VERSION}-slim AS run
ENV PYTHONUNBUFFERED=1
WORKDIR /app
COPY --from=build /install /usr/local
COPY . .
RUN python3 manage.py migrate

EXPOSE 8080
ENTRYPOINT ["python", "manage.py", "runserver", "0.0.0.0:8080"]
