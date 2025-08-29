FROM eclipse-temurin:17-jdk AS builder

WORKDIR /app

RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*

COPY . /app

RUN mvn clean install -DskipTests=true

#-------------------stage2----------------

FROM eclipse-temurin:17-jdk-alpine

WORKDIR /app

COPY --from=builder /app/target/*.jar /app/target/bankapp.jar

EXPOSE 8080

CMD ["java","-jar","/app/target/bankapp.jar"]


