pipeline {
    agent any // 어떤 서버(=에이전트)에서든 실행 가능함

    tooles {
        maven 'maven 3.9.12' // Jenkins Tools에 등록한 이름과 정확히 일치해야 함
    }

    environment {
        // 배포에 필요한 변수들 설정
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
    }    
}