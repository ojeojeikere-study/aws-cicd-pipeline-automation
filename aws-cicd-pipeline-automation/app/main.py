from fastapi import FastAPI

app = FastAPI(title='cicd-fastapi-service')

@app.get('/health')
def health_check():
    return {'status': 'Pipeline deployed successfully!'}
