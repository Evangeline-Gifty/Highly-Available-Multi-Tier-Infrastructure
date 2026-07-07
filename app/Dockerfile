FROM python:3.12

WORKDIR /app

COPY requirements.txt .

RUN apt update && pip install -r requirements.txt

COPY . .

EXPOSE 5000

CMD [ "python", "app.py" ]