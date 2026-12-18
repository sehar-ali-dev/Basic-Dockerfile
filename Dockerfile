FROM alpine:latest

ARG NAME=Captain
ENV TARGET_NAME=${NAME}

CMD ["sh", "-c", "echo \"Hello, ${TARGET_NAME}!\""]
