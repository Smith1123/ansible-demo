FROM python:3.12-slim

RUN apt update && apt install -y sshpass docker-cli && \
    pip install ansible ansible-lint docker && \
    ansible-galaxy collection install community.docker

WORKDIR /workspace
COPY src/playbook.yml /workspace/playbook.yml
COPY src/inventory.ini /workspace/inventory.ini

CMD ["ansible-playbook", "-i", "inventory.ini", "playbook.yml"]
