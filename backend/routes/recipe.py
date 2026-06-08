from fastapi import APIRouter
from sqlalchemy.orm import Session
from database.db import SessionLocal
from database.models import RecipeHistory
from services.gemini_service import detect_recipe
from datetime import datetime

router = APIRouter()

@router.post("/recipe")
async def recipe(data: dict):

    ingredients = data["ingredients"]

    recipe_text = detect_recipe(
        ingredients
    )

    db: Session = SessionLocal()

    history = RecipeHistory(
        ingredients=ingredients,
        recipe=recipe_text,
        created_at=str(datetime.now())
    )

    db.add(history)
    db.commit()

    return {
        "recipe": recipe_text
    }