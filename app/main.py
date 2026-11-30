import os
from fastapi import FastAPI

app = FastAPI(title="Lab 11 Rolling Update")

@app.get("/")
def index():
    return {"message": "Rolling Update demo", "version": os.getenv("APP_VERSION", "v1")}

@app.get("/health")
def health():
    return {"status": "ok", "version": os.getenv("APP_VERSION", "v1")}
