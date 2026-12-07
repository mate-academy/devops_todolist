ARG PYTHON_VERSION=3.8
FROM python:${PYTHON_VERSION} AS build
WORKDIR /app

COPY . .

RUN pip install --upgrade pip && \
pip install --target=/install -r requirements.txt

ENV PYTHONPATH=/install

RUN python manage.py migrate

FROM python:${PYTHON_VERSION}-slim AS run
WORKDIR /app

ENV PYTHONUNBUFFERED=1
ENV PYTHONPATH=/install

COPY --from=build /install /install
COPY --from=build /app /app

EXPOSE 8080

CMD ["python", "manage.py", "runserver", "0.0.0.0:8080"]
