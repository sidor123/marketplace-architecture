from fastapi import FastAPI, status

app = FastAPI(
    title="Users Service",
    description="Сервис управления пользователями маркетплейса",
    version="1.0.0"
)


@app.get("/health", status_code=status.HTTP_200_OK)
def health_check():
    return {"status": "ok"}


if __name__ == "__main__":
    import uvicorn
    uvicorn.run(app, host="0.0.0.0", port=8000)
