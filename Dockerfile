FROM python:alpine

RUN apk add --no-cache bluez git build-base python3-dev libffi-dev

WORKDIR /app

RUN git clone --depth=1 https://github.com/jedie/victron-ble2mqtt.git .

RUN python dev-cli.py install

ENTRYPOINT ["python", "cli.py"]
