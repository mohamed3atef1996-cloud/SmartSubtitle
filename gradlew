#!/bin/sh
# Gradle wrapper launcher (minimal). Downloads Gradle as set in gradle/wrapper/gradle-wrapper.properties.
APP_HOME=$(cd "$(dirname "$0")" && pwd -P)
if [ -n "$JAVA_HOME" ]; then JAVACMD="$JAVA_HOME/bin/java"; else JAVACMD=java; fi
if ! command -v "$JAVACMD" >/dev/null 2>&1 && [ ! -x "$JAVACMD" ]; then
  echo "ERROR: Java not found. Set JAVA_HOME (JDK 17 recommended for Gradle 8.7)." >&2
  exit 1
fi
exec "$JAVACMD" -Xmx64m -Xms64m \
  -classpath "$APP_HOME/gradle/wrapper/gradle-wrapper.jar" \
  org.gradle.wrapper.GradleWrapperMain "$@"
