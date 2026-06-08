from google import genai
from PIL import Image
from services.history_service import save_history
from dotenv import load_dotenv
import os
import io

load_dotenv()

client = genai.Client(
    api_key=os.getenv("GEMINI_API_KEY")
)


def detect_recipe(image_bytes: bytes):
    image = Image.open(io.BytesIO(image_bytes)).convert("RGB")

    response = client.models.generate_content(
        model="gemini-flash-lite-latest",
        contents=[
            image,
            """
            Analisis gambar bahan makanan ini.

            Format:

            BAHAN:
            - ...

            RESEP:
            Nama resep

            LANGKAH:
            1.
            2.
            3.

            Gunakan bahasa Indonesia.
            """
        ]
    )

    result_text = response.text

    # Simpan ke history jika diperlukan
    # save_history("scan.jpg", result_text)

    return result_text