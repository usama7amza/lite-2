# -------------------------------
# n8n + ffmpeg (Alpine compatible)
# -------------------------------

FROM n8nio/n8n:latest

USER root

# تثبيت ffmpeg باستخدام apk لأن الصورة مبنية على Alpine
RUN apk add --no-cache ffmpeg

USER node

EXPOSE 5678
ENTRYPOINT ["tini", "--", "n8n"]
