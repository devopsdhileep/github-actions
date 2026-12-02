# Use java base Image
FROM eclipse-temurin:8u514-b01-jre-resolute

#Set the working directory inside the container
WORKDIR /app

# Copy the source code into the working directory
# . means the current working directory inside the container (/app)
COPY app.java .

# Compile the Java source code into bytecode (app.class)
# javac is the Java compiler; it converts source code into Java bytecode,
# not directly into machine language.
RUN javac app.java

# Start the Java application
# java app executes the compiled app.class file <the above code converts the app.java to app.class >
CMD ["java", "app"]
