# run.py — نقطه‌ی ورود سرویس Gateway
#
# چرا run.py و نه python main.py؟
# در ساختار پروژه، main.py و relay_vless.py یکدیگر را در سطح ماژول ایمپورت
# می‌کنند (circular import). اگر main.py مستقیماً به‌عنوان اسکریپت اجرا شود،
# ماژول آن با نام __main__ و بار دوم با نام main بارگذاری می‌شود و ایمپورت‌ها
# به ImportError می‌رسند. اجرای از طریق uvicorn (که «main:app» را ایمپورت
# می‌کند) این مشکل را ندارد — روی Railway هم سرویس به همین شکل اجرا می‌شد.
# این فایل فقط همان اجرای uvicorn را با خواندن PORT/HOST از محیط انجام می‌دهد.

import os

import uvicorn

if __name__ == "__main__":
    uvicorn.run(
        "main:app",
        host=os.environ.get("HOST", "0.0.0.0"),
        port=int(os.environ.get("PORT", 8000)),
        log_level="info",
        workers=1,
    )
