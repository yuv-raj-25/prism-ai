from fastapi import FastAPI

app = FastAPI(title="PRISM-AI")


@app.get("/")
async def root():
    return {"message": "PRISM-AI API running"}