FROM pharo-loader:sut

COPY --chown=pharo:users ./source ./source
COPY --chown=pharo:users ./.git ./.git
RUN pharo metacello install gitlocal://./source Buoy --groups Deployment
