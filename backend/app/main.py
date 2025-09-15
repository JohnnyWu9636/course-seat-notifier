import os
import logging
from fastapi import FastAPI
from .logging_config import configure_logging

configure_logging()
log = logging.getLogger("app")
APP_VERSION = os.getenv("APP_VERSION", "0.0.1")

app = FastAPI(title="Course Seat Notifier API", version=APP_VERSION)

@app.get("/healthz")
def healthz():
    log.info("health_check", extra={"endpoint": "/healthz"})
    return {"status": "ok", "version": APP_VERSION}
