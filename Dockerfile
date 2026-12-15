ARG SWIFT_VERSION=6.4.4
ARG VARIANT=resolute
ARG SDK_VERSION=0.1.0

FROM swift:${SWIFT_VERSION}-${VARIANT}

ARG SWIFT_VERSION
ARG SDK_VERSION

ENV SWIFT_VERSION=${SWIFT_VERSION}
ENV SDK_VERSION=${SDK_VERSION}
ENV CHECKSUM=3360d7f1266fa76c74dd5ab91faab000486d536b3fcebea7166e36580c398e2c

COPY ./swift-${SWIFT_VERSION}-RELEASE_static-linux-${SDK_VERSION}.artifactbundle.tar.gz /tmp/swift-${SWIFT_VERSION}-RELEASE_static-linux-${SDK_VERSION}.artifactbundle.tar.gz

RUN swift sdk install \
    /tmp/swift-${SWIFT_VERSION}-RELEASE_static-linux-${SDK_VERSION}.artifactbundle.tar.gz \
    --checksum ${CHECKSUM}
RUN rm /tmp/swift-${SWIFT_VERSION}-RELEASE_static-linux-${SDK_VERSION}.artifactbundle.tar.gz
