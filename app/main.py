import logging
import random
import time

from fastapi import FastAPI, HTTPException

from app.config import settings

# Configure logging
logging.basicConfig(level=logging.INFO)
logger = logging.getLogger("sysadmin-board")

app = FastAPI(title=settings.APP_NAME)


@app.get("/")
async def root():
    """Returns the welcome message."""
    logger.info("Root endpoint called")
    return {"message": settings.WELCOME_MESSAGE}


@app.get("/health")
async def health_check():
    """Basic health check endpoint."""
    return {"status": "healthy", "version": "0.1.0"}


@app.get("/process")
async def process_data():
    """
    Simulates a processing task.
    Occasionally fails or runs slowly to demonstrate observability.
    """
    # Simulate random latency
    latency = random.uniform(0.1, settings.LATENCY_MAX)
    time.sleep(latency)

    # Simulate random errors
    if random.random() < settings.ERROR_RATE:
        logger.error("Processing failed due to random simulation error")
        raise HTTPException(status_code=500, detail="Random processing error occurred")

    logger.info(f"Processed data in {latency:.2f}s")
    return {"status": "completed", "processing_time": latency}


if __name__ == "__main__":
    import uvicorn

    uvicorn.run(app, host="0.0.0.0", port=8000)
