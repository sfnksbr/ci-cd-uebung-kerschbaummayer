ARG APP_IMAGE=sfnksbr/ci-cd-uebung-kerschbaummayer:dev
FROM ${APP_IMAGE}

# This test JAR is only cataloged by the scanners. The application classpath is /app/app.jar.
ADD --checksum=sha256:372541e41666f9946c6417bd32df76869b2ca688c9585f6ddfe549c0fc51e7a6 \
    https://repo.maven.apache.org/maven2/com/fasterxml/jackson/core/jackson-databind/2.12.6/jackson-databind-2.12.6.jar \
    /opt/ue04-scan-fixture/jackson-databind-2.12.6.jar
