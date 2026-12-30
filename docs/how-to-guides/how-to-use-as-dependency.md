# How to use as dependency

In your `Dockerfile` put something like:

```dockerfile
FROM ghcr.io/ba-st/pharo:v14.0.1
```

If you want to create a custom Pharo image it's better to use multi-stage builds
using `pharo-loader` as the base to load the code. This image disables Epicea,
configures Iceberg to use HTTPS, loads the packages having changes in the image
without asking, and can load code from a clone having a detached `HEAD`.

For example

```dockerfile
FROM ghcr.io/ba-st/pharo-loader:v14.0.1 AS loader
RUN pharo metacello install github://owner/repo:branch Project

FROM ghcr.io/ba-st/pharo:v14.0.1
COPY --from=loader /opt/pharo/Pharo.image ./
COPY --from=loader /opt/pharo/Pharo.changes ./
COPY --from=loader /opt/pharo/Pharo*.sources ./

...
```
