# Matches the environment used by .github/actions/setup/action.yml
FROM mcr.microsoft.com/devcontainers/java:1-21-bookworm

ARG BUILD_TOOLS_VERSION=36.0.0
ARG NDK_VERSION=29.0.14206865
ARG ANDROID_COMPILE_SDK=36
ARG CMDLINE_TOOLS_VERSION=13114758

ENV ANDROID_HOME=/opt/android-sdk \
    ANDROID_SDK_ROOT=/opt/android-sdk \
    BUILD_TOOLS_VERSION=${BUILD_TOOLS_VERSION} \
    NDK_VERSION=${NDK_VERSION}

# The base image ships a Yarn apt source whose GPG key Yarn has rotated;
# drop it so apt-get update doesn't fail on NO_PUBKEY 62D54FD4003F6525.
RUN rm -f /etc/apt/sources.list.d/yarn.list \
    && apt-get update \
    && apt-get install -y --no-install-recommends unzip curl ca-certificates file \
    && rm -rf /var/lib/apt/lists/*

RUN mkdir -p "${ANDROID_HOME}/cmdline-tools" \
    && curl -fsSL "https://dl.google.com/android/repository/commandlinetools-linux-${CMDLINE_TOOLS_VERSION}_latest.zip" -o /tmp/cmdline-tools.zip \
    && unzip -q /tmp/cmdline-tools.zip -d "${ANDROID_HOME}/cmdline-tools" \
    && mv "${ANDROID_HOME}/cmdline-tools/cmdline-tools" "${ANDROID_HOME}/cmdline-tools/latest" \
    && rm /tmp/cmdline-tools.zip

ENV PATH="${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools:${PATH}"

RUN yes | sdkmanager --licenses > /dev/null \
    && sdkmanager \
        "platform-tools" \
        "platforms;android-${ANDROID_COMPILE_SDK}" \
        "build-tools;${BUILD_TOOLS_VERSION}" \
        "ndk;${NDK_VERSION}"

ENV PATH="${ANDROID_HOME}/build-tools/${BUILD_TOOLS_VERSION}:${ANDROID_HOME}/ndk/${NDK_VERSION}:${ANDROID_HOME}/ndk/${NDK_VERSION}/toolchains/llvm/prebuilt/linux-x86_64/bin:${PATH}"

RUN chown -R vscode:vscode "${ANDROID_HOME}"
