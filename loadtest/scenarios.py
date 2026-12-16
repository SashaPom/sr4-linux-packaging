from molotov import scenario


@scenario()
async def health_returns_json(session):
    async with session.get("http://127.0.0.1:8040/health") as response:
        assert response.status == 200
        assert await response.json() == {"status": "ok"}
