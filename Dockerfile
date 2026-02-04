FROM jenkins/jenkins:lts

USER root

RUN apt-get update && apt-get install -y \
    python3 \
    python3-pip \
    python3-venv \
    chromium \
    chromium-driver \
    && apt-get clean

RUN pip3 install --break-system-packages robotframework robotframework-seleniumlibrary

USER jenkins
