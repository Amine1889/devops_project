# Student Management API: CI/CD pipeline with Jenkins, Docker & Kubernetes

A Spring Boot REST API (students, departments, courses, enrollments) used as the base for a complete **CI/CD pipeline**: build, test, code-quality analysis, containerisation and deployment to Kubernetes.

## Pipeline

```
GitHub ──► Jenkins ──► Maven build + tests ──► SonarQube ──► Docker image ──► Docker Hub ──► Kubernetes
```

| Stage | What it does |
|---|---|
| Checkout | Pulls the `main` branch |
| Build & Unit Tests | `mvn clean package` |
| SonarQube Analysis | Static analysis, before anything is shipped |
| Build Docker Image | Image tagged with the Jenkins build number (traceable versions) |
| Push Image | Login with **Jenkins credentials**, never hard-coded |
| Deploy to Kubernetes | Applies the manifests, rolls out the new tag (2 replicas, NodePort 30080) |

## Security choices
- **No secrets in the repository**: Docker Hub credentials live in the Jenkins credentials store; database credentials in a Kubernetes `Secret`.
- **Code-quality gate before deployment**: SonarQube runs before the image is built.
- **Hardened container**: JRE-only base image, runs as a **non-root** user; pods forbid privilege escalation.

## Run it

**1. Jenkins**: add a *Username with password* credential with ID `dockerhub`.

**2. Kubernetes**: create the namespace and the database secret (not stored in Git):
```bash
kubectl create namespace devops
kubectl -n devops create secret generic db-credentials \
  --from-literal=username=<db-user> --from-literal=password=<db-password>
```

**3.** Run the pipeline. The API is then reachable at `http://<node-ip>:30080/student`.

## Stack
`Java 17` · `Spring Boot 3` · `MySQL` · `Maven` · `Jenkins` · `SonarQube` · `Docker` · `Kubernetes`
