from fastapi import FastAPI from fastapi.responses import HTMLResponse from fastapi.staticfiles import StaticFiles import requests import yaml import os
app = FastAPI(title="DevOps Dashboard API")
Load config
with open('config.yaml', 'r') as f: config = yaml.safe_load(f)
Mount frontend static files
app.mount("/static", StaticFiles(directory="frontend"), name="static")
@app.get("/", response_class=HTMLResponse) async def dashboard(): with open("frontend/index.html") as f: return f.read()
@app.get("/repos") async def get_repos(): headers = {"Authorization": f"token {config['github_token']}"} repos_data = [] for repo in config['repos']: url = f"https://api.github.com/repos/{repo}" resp = requests.get(url, headers=headers) if resp.status_code == 200: data = resp.json() repos_data.append({ "name": data["name"], "stars": data["stargazers_count"], "forks": data["forks_count"], "issues": data["open_issues_count"] }) return {"repos": repos_data}
@app.get("/analytics") async def get_analytics(): # Proxy to Java service resp = requests.get("http://java-service:8080/trends") return resp.json()
if name == "main": import uvicorn uvicorn.run(app, host="0.0.0.0", port=8000)
