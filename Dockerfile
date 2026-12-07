# ── Gateway — استقرار روی سرور شخصی (VPS) ──────────────────────────────────────
# تصویر پایه: Python 3.11 (سازگار با نسخه‌های پین‌شده‌ی requirements.txt)
FROM python:3.11-slim

WORKDIR /app

ENV PYTHONDONTWRITEBYTECODE=1 \
    PYTHONUNBUFFERED=1 \
    PIP_NO_CACHE_DIR=1 \
    DATA_DIR=/app/data \
    PORT=8000

# نصب وابستگی‌ها (لایه‌ی جدا تا در buildهای بعدی کش شود)
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# کد پروژه
COPY . .

RUN mkdir -p /app/data

EXPOSE 8000

# بررسی سلامت سرویس از طریق endpoint داخلی /health
HEALTHCHECK --interval=30s --timeout=5s --start-period=15s --retries=3 \
    CMD python -c 'import os,urllib.request; urllib.request.urlopen("http://127.0.0.1:%s/health" % os.environ.get("PORT", "8000"), timeout=4)' || exit 1

# run.py همان uvicorn main:app را با PORT/HOST از محیط اجرا می‌کند
# (اجرای مستقیم python main.py به‌دلیل circular import بین main و relay_vless کار نمی‌کند)
CMD ["python", "run.py"]
