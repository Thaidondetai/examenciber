pipeline {
    agent any

    stages {
        stage('Construcción (Build)') {
            steps {
                echo 'Construyendo la imagen Docker de la aplicación...'
                sh 'docker build -t eft-securedev-lab:latest .'
            }
        }

        stage('Pruebas (Test & Security SAST)') {
            steps {
                echo 'Ejecutando análisis estático con Bandit...'
                sh 'python3 -m venv .venv'
                sh '.venv/bin/pip install bandit'
                sh '.venv/bin/bandit -r vulnerable_flask_app.py create_db.py || true'
            }
        }

        stage('Despliegue (Deploy & DAST)') {
            steps {
                echo 'Desplegando el entorno con Docker Compose...'
                sh 'docker compose up -d --build'

                echo 'Ejecutando escaneo dinámico con OWASP ZAP...'
                sh 'docker run --rm --network="host" zaproxy/zap-stable zap-baseline.py -t http://127.0.0.1:5000/ || true'
            }
        }
    }
}