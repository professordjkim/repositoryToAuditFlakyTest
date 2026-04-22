FROM maven:3.8.8-amazoncorretto-8 AS builder
WORKDIR /workspace

# Cache dependencies layer
COPY pom.xml .
RUN mvn -B -DskipTests=true dependency:go-offline

# Copy project and default to running tests
COPY . .

CMD ["mvn", "test"]
