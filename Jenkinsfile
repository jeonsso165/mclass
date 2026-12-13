pipeline {
    agent any // 어떤 서버(=에이전트)에서든 실행 가능함

    tools {
        maven 'maven 3.9.12' // Jenkins Tools에 등록한 이름과 정확히 일치해야 함
    }

    environment {
        // 배포에 필요한 변수들 설정
        DOCKER_IMAGE   = "demo-app"                // 도커 이미지 이름
        CONTAINER_NAME = "springboot-container"    // 도커 컨테이너 이름
        JAR_FILE_NAME  = "app.jar"                 // 복사할 JAR 파일 이름
        PORT           = "8081"                    // 컨테이너와 연결할 포트

        REMOTE_USER = "ec2-user"                   // 원격(spring) 서버 사용자
        REMOTE_HOST = "13.211.97.51"               // 원격(spring) 서버 IP

        REMOTE_DIR = "/home/ec2-user/deploy"       // 원격 서버 배포 경로

    }

    stages {
        // 무슨작업하는지 작성하는 부분

        stage('Git Checkout') {
             steps {
                //코드 작성부
                // Jenkins가 연결된 Git 저장소에서 최신 코드 체크아웃
                checkout scm
             }
        }

        stage('Maven Build') {
            steps {
                // 테스트 스킵하고 메이븐 빌드
                // 빌드를 수행하면 demo-0.0.1-SANPSTOP.jar 파일이 만들어짐
                sh 'mvn clean package -DskipTests'
            }
        }

        stage('Prepare Jar') {
            steps {
                // 빌드 결과물을 app.jar라는 고정 이름으로 복사
                sh 'cp target/demo-0.0.1-SNAPSHOT.jar ${JAR_FILE_NAME}'
            }

        }
    }    
}