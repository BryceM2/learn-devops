# ------------------------------------------------------------------
# INSTRUCTIONS:
# This file is incomplete!
# Use your AI assistant to help you fill in the missing commands.
# ------------------------------------------------------------------

# 1. Choose a base image (Search for "python official docker image")
# FROM ...

# 2. Set the working directory
# WORKDIR /app

# 3. Install dependencies
# Hint: We use 'uv' in this project.
# You can either install uv here, or use a multi-stage build (advanced).
# A simpler way is to just install standard pip and install the requirements.
# But try to use 'uv' if you can! 
# COPY pyproject.toml .
# RUN ...

# 4. Copy your application code
# COPY ...

# 5. Expose the port (8000)
# EXPOSE ...

# 6. Define the command to run the app
# CMD ["uvicorn", "app.main:app", "--host", "0.0.0.0", "--port", "8000"]

