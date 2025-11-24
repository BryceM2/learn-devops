# Lesson 1: Making Changes (Git & GitHub)

## The Concept: "Save Points" for Code
Imagine you are writing a massive book. You wouldn't want to rewrite the whole thing just to change one character's name, right? And if you didn't like the change, you'd want a way to "undo" it instantly.

**Git** is a tool that saves "versions" of your project.
**GitHub** is a website where those versions live in the cloud (like Google Drive for code).

## Your Mission
The "Welcome Message" of the website is boring. You need to update it to something exciting. But you can't just edit the main file directly—that's dangerous! You need to make a copy, edit the copy, and then ask for permission to merge it back.

## Tools You Need
*   [**GitHub Desktop**](https://desktop.github.com/): Download and install this. It makes using Git much easier.

## Steps

1.  **Fork and Clone the Repository**:
    *   **Fork**: Go to the original repository on GitHub (the one your friend gave you). Click the "Fork" button in the top right. This creates your own copy on GitHub.
    *   **Clone**: Open GitHub Desktop. Click `File` -> `Clone Repository`. Find your forked repository (it should be under "Your Repositories"). Click "Clone" and choose where to save it on your computer.
    *   *Why Fork?* This gives you your own copy to experiment with. You can break things without affecting the original!

2.  **Open the Project**:
    *   In GitHub Desktop, the project should already be open (from the clone step above).
    *   If not, go to `File` -> `Add Local Repository` and select the folder where you cloned the project.

3.  **Create a "Branch" (The Safe Copy)**:
    *   In GitHub Desktop, look for the "Current Branch" button (usually at the top).
    *   Click `New Branch`.
    *   Name it `update-welcome-message`.
    *   *Why?* This creates a parallel universe for your code. If you break everything here, the main app is still safe.

4.  **Make the Change**:
    *   Open the file `app/config.py` in your code editor Cursor.
    *   Find the `WELCOME_MESSAGE` line.
    *   Change the text to: `"System Operational: Ready for Cloud Deployment!"`
    *   Save the file.

5.  **Verify the Change (Run the App)**:
    *   Before we save this to history, let's make sure it actually works.
    *   Open the Terminal in Cursor (`Terminal` -> `New Terminal`).
    *   **First-time setup**: Install `mise` (if you haven't already):
        ```bash
        curl https://mise.run | sh
        ```
        *   Close and reopen your terminal after installation. Get stuck with this? Ask Cursor!
    *   Install the dependencies (using `uv` via `just`):
        ```bash
        just install
        ```
    *   Run the application:
        ```bash
        just run
        ```
    *   Open `http://127.0.0.1:8000` in your browser.
    *   You should see your new message!
    *   *Stop the app*: Click in the terminal and press `Ctrl+C`.

6.  **Save ("Commit") the Change**:
    *   Go back to GitHub Desktop. You should see your change listed on the left!
    *   In the bottom left box, type a summary: "Update welcome message".
    *   Click **Commit**. This saves a "checkpoint."

7.  **Submit for Review ("Pull Request")**:
    *   Click **Publish Branch** (or "Push"). This sends your branch to GitHub.com.
    *   Click **Create Pull Request** (PR).
    *   This will open a webpage. Click "Create Pull Request".
    *   *Goal*: Send the link to your reviewer (me!). I will check your code and approve it.
