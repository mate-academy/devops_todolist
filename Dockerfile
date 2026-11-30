ARG PYTHON_VERSION=3.12

FROM python:${PYTHON_VERSION}-slim AS build

WORKDIR /app
COPY requirements.txt .
RUN pip install -r requirements.txt
COPY . .
RUN python manage.py migrate

FROM python:${PYTHON_VERSION}-slim
WORKDIR /app
ENV PYTHONUNBUFFERED=1
COPY --from=build /usr/local /usr/local
COPY --from=build /app /app
EXPOSE 8080
CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]