# Python base image version (shared by both stages)
ARG PYTHON_VERSION=3.11

# ========== Build stage ==========
FROM python:${PYTHON_VERSION} AS build

WORKDIR /app

# Install dependencies into a separate venv, so it can be copied to the run stage
RUN python -m venv /venv
ENV PATH="/venv/bin:$PATH"

COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

COPY . .

# Create the database schema
RUN python manage.py migrate

# ========== Run stage ==========
FROM python:${PYTHON_VERSION}-slim

WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PATH="/venv/bin:$PATH"

COPY --from=build /venv /venv
COPY --from=build /app /app

EXPOSE 8080

CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]
