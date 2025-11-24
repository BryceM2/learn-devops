# Lesson 2: Containerization (The Shipping Container)

## The Concept: "It Works on My Machine?"
Have you ever had a file that opened fine on your computer but looked weird on your friend's phone? Software has the same problem. It works on your laptop because you have specific settings, but it breaks on the server.

**Containers** solve this. Think of a shipping container on a cargo ship. It doesn't matter if the ship is carrying cars, bananas, or TVs—the container is always the same standard size.

A **Docker Container** is a standard box for your code. It includes the code, the settings, and the operating system tools it needs. If the box runs on your laptop, it guarantees it will run on the cloud.

## Prerequisites
*   **Docker Desktop**: Download and install [Docker Desktop](https://www.docker.com/products/docker-desktop/). This is the tool that runs the containers on your laptop.

## Learning Resource
*   Check out [Docker Zero to Hero](https://github.com/iam-veeramalla/Docker-Zero-to-Hero) (Read the "What is a container?" section).

## Your Mission
Turn your Python application into a "shippable box" (a Docker Image).

## Steps

1.  **The Recipe (`Dockerfile`)**:
    *   Look at the file named `Dockerfile` in your project folder.
    *   This is a recipe card. It tells the computer: "Start with Linux, add Python, copy my files, and run this command."
    *   I have left it blank! Use your AI assistant (Cursor) to help you fill it in.
    *   *Prompt Idea*: "I need a Dockerfile for a Python application. Help me finish it and explain to me what you are doing. I know nothing about Docker and want to learn!"

2.  **Build the Box (The Image)**:
    *   Open your terminal (or VS Code terminal).
    *   Run the build command:
        ```bash
        docker build -t sysadmin-board .
        ```
    *   *Breakdown*:
        *   `docker build`: "Bake the recipe."
        *   `-t sysadmin-board`: "Tag (name) it 'sysadmin-board'."
        *   `.`: "Look for the Dockerfile in the current folder."

3.  **Run the Box (The Container)**:
    *   Run the container:
        ```bash
        docker run -p 8080:8000 sysadmin-board
        ```
    *   *Breakdown*:
        *   `docker run`: "Start a container."
        *   `-p 8080:8000`: "Connect port 8080 on my laptop to port 8000 inside the container."

4.  **Verify**:
    *   Open your browser to `http://localhost:8080`.
    *   If you see your welcome message, congratulations! You are running code inside a virtual Linux environment.

5.  **Cleanup**:
    *   To stop the container, press `Ctrl+C` in the terminal.
    *   Or open the Docker Desktop Dashboard and click the "Stop" (Square) button next to your container.
