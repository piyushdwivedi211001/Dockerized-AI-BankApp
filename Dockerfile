 # get the base image for java 
 
FROM eclipse-temurin:21-jdk-jammy

# put a code in a working directory 

WORKDIR /app

# Copy all the code files 

COPY . .

#install the libraries with maven

RUN chmod +x mvnw && ./mvnw clean package -DskipTests 

#indicate the ports 

EXPOSE 8080

ENTRYPOINT ["sh", "-c" , "java -jar target/*.jar"]

