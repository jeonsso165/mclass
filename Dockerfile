# docker hub에서 jdk 이미지 다운로드
FROM eclipse-temurin:17-jdk

# JAR 파일이 저장될 작업 디렉토리 설정
WORKDIR /app

# Maven 빌드 후 생성된 JAR 파일을 컨테이너 /app에 app.jar로 복사
# 서버에서 생성되는 jar 파일 이름을 임의로 변경함(지정)
COPY app.jar app.jar

# 실행 포트 지정
EXPOSE 8081

# 컨테이너 실행 시 JAR 실행
# 이전 수업에서는 jenkins 서버에서 명령어 사용해서 수동으로 돌려줬었음 -> 이제 jar 실행을 자동화 한 것
ENTRYPOINT ["java", "-jar", "app.jar"]