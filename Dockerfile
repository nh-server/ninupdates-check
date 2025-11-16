FROM python:3.9-slim

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

ENV HOME /home/ninupdates-check
RUN useradd -m -d $HOME -s /bin/sh -u 2547 ninupdates-check

RUN pip install --no-compile --no-cache-dir apscheduler==3.8.1 feedparser==6.0.8 requests==2.27.1

WORKDIR $HOME
USER ninupdates-check
COPY . .

CMD ["python3", "ninupdates-check.py"]
