# -------------------------------
# n8n + ffmpeg (ready for Railway)
# -------------------------------

# استخدم آخر إصدار رسمي من n8n
FROM n8nio/n8n:latest

# نحتاج صلاحيات root لتثبيت ffmpeg
USER root

# تثبيت ffmpeg داخل الحاوية
RUN apt-get update && apt-get install -y ffmpeg && rm -rf /var/lib/apt/lists/*

# رجوع لصلاحيات المستخدم node (الأصلية)
USER node

# المنفذ الافتراضي لـ n8n
EXPOSE 5678

# تشغيل n8n تلقائيًا عند الإقلاع
ENTRYPOINT ["tini", "--", "n8n"]
