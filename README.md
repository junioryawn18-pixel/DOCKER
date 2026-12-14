# Assignment #4: Application Containerization

This is a small Express app I used to practice running an application with Docker.

## Application Overview

The app shows a web page at `/` and has a status endpoint at `/api/status`. It also has a health check at `/health`. It uses port 3000 unless a different `PORT` is set.

## What's Included

- `app.js` starts the Express server
- `package.json` lists the app's dependencies and start command
- `public/` has the page and its stylesheet
- `Dockerfile` contains the steps to build the image

## Running Without Docker (for reference only)

To run it locally without Docker, install the packages and start the app:

```bash
npm install
npm start
```

## Your Docker Assignment

**DO NOT MODIFY THE APPLICATION CODE**

For this assignment, I created a Dockerfile to package the existing app. The goal is to build an image, run it in a container, and check that it works. The application code was provided for the assignment.

## Starting the Application

### Build the Image

```bash
docker build -t docker-demo-app .
```

### Run the App

```bash
docker run -d -p 3000:3000 --name docker-demo-container docker-demo-app
```

### Manage the Container

I can check that it is running with `docker ps`. To stop it, use
`docker stop docker-demo-container`. To start it again, use
`docker start docker-demo-container`. After stopping it, remove it with
`docker rm docker-demo-container`.

## Screenshots

![Home page at localhost:3000](screenshots/home-page.png)

![API status at localhost:3000/api/status](screenshots/api-status.png)

## Reflection Question

**How does containerization with Docker differ from using virtual machines, and why might a development team choose Docker containers over VMs for deploying applications like the one you just containerized?**

Virtual machines act like separate computers: they emulate hardware and run a full guest operating system on a hypervisor. Containers share the host's kernel and isolate the app and the dependencies it needs. Since containers don't need a whole guest OS, they are smaller, start faster, and use fewer resources.

Containers can also run the same way on a laptop, in CI, or in the cloud. The Dockerfile records how the app's environment is set up, so it can be recreated later. VMs are still useful when stronger isolation is needed or when an app needs a different operating system.


## Application Requirements for Docker

For this app, the Docker image needs a Node.js runtime and the application files. It also needs to install dependencies with `npm install`, expose port 3000, and start the app with `npm start` so it can be accessed from the host machine.

## Verification

After starting the container, open `http://localhost:3000` to see the page. The `/api/status` address should return JSON with the app's status.

## Troubleshooting Tips

- Check that the port mapping in `docker run` is `3000:3000`
- Check the container output with `docker logs docker-demo-container`
- Make sure the image was built from this project's folder

## File Structure Expected

```
docker-assignment/
├── Dockerfile
├── .dockerignore
├── app.js
├── package.json
├── public/
│   ├── index.html
│   └── style.css
├── screenshots/
│   └── .gitkeep
└── README.md
```