from pydantic_settings import BaseSettings


class Settings(BaseSettings):
    APP_NAME: str = "SysAdmin Board"
    WELCOME_MESSAGE: str = "Welcome to the SysAdmin Status Board! System is nominal."
    API_KEY: str = "default-insecure-key"  # Students will change this later

    # Simulation settings
    ERROR_RATE: float = 0.1  # 10% chance of error
    LATENCY_MAX: float = 2.0  # Max latency in seconds


settings = Settings()
