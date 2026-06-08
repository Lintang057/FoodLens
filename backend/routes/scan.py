from fastapi import APIRouter, UploadFile, File
from sqlalchemy.orm import Session
from datetime import datetime

from database.db import SessionLocal
from database.models import RecipeHistory
from services.gemini_service import detect_recipe

router = APIRouter()


@router.post("/scan")
async def scan(
    file: UploadFile = File(...)
):

    image_bytes = await file.read()

    result = detect_recipe(image_bytes)

    db: Session = SessionLocal()

    history = RecipeHistory(
        ingredients="Hasil Scan Foto",
        recipe=result,
        created_at=str(datetime.now())
    )

    db.add(history)
    db.commit()

    db.close()

    return {
        "result": result
    }