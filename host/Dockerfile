FROM eclipse-temurin:21-jre-jammy
RUN apt-get update && apt-get install -y --no-install-recommends openssh-server python3 && rm -rf /var/lib/apt/lists/* \
    && rm -f /etc/ssh/ssh_host_* && ln -s "$JAVA_HOME/bin/java" /usr/local/bin/java \
    && useradd -m -s /bin/bash deploy && mkdir -p /run/sshd /home/deploy/.ssh && chown -R deploy:deploy /home/deploy/.ssh
CMD ["sh", "-c", "install -o deploy -g deploy -m 600 /tmp/deploy.pub /home/deploy/.ssh/authorized_keys && ssh-keygen -A && exec /usr/sbin/sshd -D -e"]
