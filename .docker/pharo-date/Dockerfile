FROM pharo-runtime:sut

RUN pharo metacello install github://ba-st-dependencies/Teapot:v5 Teapot --groups Deployment
COPY start.st ./
CMD [ "pharo", "st", "start.st"]
