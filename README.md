# Simple Test Application for K3d + ArgoCD Demo

A basic Flask application with distinct versions for demonstrating GitOps deployment.
- Is used with K3d and ArgoCD to showcase automated rollouts and version management in Kubernetes.  
- In GitLab, to showcase CI/CD pipelines.

---

## Application Files

- `app-v1.py` - Version 1 source code
- `app-v2.py` - Version 2 source code
- `app.py` - is used in Dockerfile, the script copies above versions of the app before building the image (v1 or v2), both versions are available on dockerhub with tags `svvoii/iot-app:v1` and `svvoii/iot-app:v2`  

---

## Version Differences

### Version 1
- Blue theme dashboard
- Endpoints: `/` (HTML), `/health` (JSON)

### Version 2
- Green theme dashboard
- Endpoints: `/` (HTML), `/health` (JSON), `/metrics` (JSON)
- Additional endpoint (/metrics)

---

## Local Testing

Run the application locally:
```bash
pip install -r requirements.txt
python app.py
# Visit http://localhost:8888
```

Test Docker images before pushing:
```bash
chmod +x test-local.sh
./test-local.sh
```

---

# Build your own Docker Images

The script file `build-and-push-multiarch.sh` builds Docker images (AMD64 and ARM64) for 2 versions of the app and pushes them to Docker Hub.  
- You must pass your Docker Hub username as an argument to the script : `./build-and-push-multiarch.sh <your-dockerhub-username>`  
- Also requires Docker PAT (Personal Access Token) for authentication, which should be obtained from Docker account.  
- To customize the application modify `app-v1.py` and `app-v2.py` files.  
- Script `test-local.sh` is used to test the built images locally before pushing to Docker Hub.  


## Building and Pushing Images

Build multi-architecture images (AMD64 and ARM64) and push to Docker Hub:
```bash
chmod +x build-and-push-multiarch.sh
./build-and-push-multiarch.sh <your-dockerhub-username>
```

This creates:
- `<docker-username>/iot-app:v1`
- `<docker-username>/iot-app:v2`

---

## Demo Features

When deployed to Kubernetes, the app displays:
- Version badge (v1 or v2)
- Hostname (shows pod name in k8s)
- Current timestamp
- Available endpoints
- Color-coded theme for instant visual feedback

Perfect for demonstrating ArgoCD automated rollouts and automatic version switching.

---
