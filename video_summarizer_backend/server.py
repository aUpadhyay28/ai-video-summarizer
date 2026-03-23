from fastapi import FastAPI, UploadFile, File
import shutil
import os
from main import video_to_summary

app = FastAPI()

UPLOAD_FOLDER = "uploads"
os.makedirs(UPLOAD_FOLDER, exist_ok=True)


@app.post("/summarize")
async def summarize_video(file: UploadFile = File(...)):

    file_path = os.path.join(UPLOAD_FOLDER, file.filename)

    # Save uploaded video
    with open(file_path, "wb") as buffer:
        shutil.copyfileobj(file.file, buffer)

    try:
        # Run your full pipeline
        summary = video_to_summary(file_path)

        return {
            "status": "success",
            "summary": summary
        }

    except Exception as e:
        return {
            "status": "error",
            "message": str(e)
        }

    finally:
        # Cleanup video file
        if os.path.exists(file_path):
            os.remove(file_path)