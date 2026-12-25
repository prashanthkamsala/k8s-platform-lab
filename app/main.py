from fastapi import FastAPI
import os

app = FastAPI()

@app.get("/healthz")
def healthz():
    return {"status": "ok"}

@app.get("/api/v1/orders")
def get_orders():
    return {
        "service": "orders-api",
        "version": os.getenv("APP_VERSION", "dev"),
        "orders": [{"id": 101, "item": "cloud-node", "status": "shipped"}]
    }