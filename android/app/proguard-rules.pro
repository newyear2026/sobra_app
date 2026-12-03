# Picked up by the Flutter Gradle plugin for release builds.

# OkHttp, which arrives with the Liftoff Monetize (Vungle) mediation SDK,
# probes for optional TLS providers at runtime and falls back to the
# platform's own when they are absent. R8 treats the missing classes as an
# error and stops the release build, so they are declared absent on purpose.
# These are OkHttp's own recommended rules.
-dontwarn org.bouncycastle.jsse.**
-dontwarn org.conscrypt.**
-dontwarn org.openjsse.**
