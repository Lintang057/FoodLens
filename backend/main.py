from fastapi import FastAPI
from fastapi.middleware.cors import CORSMiddleware

from database.db import engine
from database.models import Base
from services.history_service import get_history

from routes.scan import router as scan_router
from routes.recipe import router as recipe_router
from routes.history import router as history_router

app = FastAPI(
    title="FoodLens API"
)

Base.metadata.create_all(bind=engine)

# CORS
app.add_middleware(
    CORSMiddleware,
    allow_origins=["*"],  # nanti bisa diganti domain tertentu
    allow_credentials=True,
    allow_methods=["*"],
    allow_headers=["*"],
)

# Router
app.include_router(scan_router)
app.include_router(recipe_router)
app.include_router(history_router)
app.include_router(history_router)

@app.get("/")
def home():
    return {
        "status": "FoodLens API Running"
    }