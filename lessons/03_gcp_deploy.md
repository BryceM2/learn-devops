# Lesson 3: Going to the Cloud (Google Cloud)

## The Concept: Renting a Supercomputer
Right now, the app is running on your laptop. If you turn off your laptop, the app dies. To make it available 24/7 to the whole world, we need to put it on a server that never turns off.

We will use **Google Cloud Platform (GCP)**. specifically a service called **Cloud Run**.
*   **Cloud Run**: You give Google your Docker Container (the box from Lesson 2), and they run it for you. You don't have to worry about updates, electricity, or hardware.

## Your Mission
Upload your "Box" (Container) to Google and get a real URL (like `https://my-app.a.run.app`) to show your friends.

## Steps

1.  **Get a Google Cloud Account**:
    *   Go to [console.cloud.google.com](https://console.cloud.google.com).
    *   Sign up (you get free credits).
    *   Create a "Project" (call it `learning-devops`).

2.  **The Warehouse (Artifact Registry)**:
    *   Google needs a place to store your "Box" before it runs it. This is called the **Artifact Registry**.
    *   Search for "Artifact Registry" in the search bar at the top.
    *   Click "Create Repository".
    *   Name: `my-repo`. Format: `Docker`. Region: `us-central1` (or close to you).

3.  **Push the Box**:
    *   Now comes the tricky part (The Command Line). We need to send the file from your laptop to the Warehouse.
    *   You will need the `gcloud` tool installed.
    *   *Ask your AI Assistant*: "How do I push a local docker image to Google Artifact Registry?"
    *   *Goal*: You want to see your image appear in the Google Cloud Console web page inside your repository.

4.  **Launch It (Cloud Run)**:
    *   Search for "Cloud Run" in the Google Console.
    *   Click **Create Service**.
    *   Click "Select" and find the image you just uploaded to the Warehouse.
    *   **Important**: Check "Allow unauthenticated invocations" (This makes it public so we can see it).
    *   Click **Create**.

5.  **Success**:
    *   Google will give you a URL. Click it.
    *   If you see your app, you are officially a Cloud Engineer!
