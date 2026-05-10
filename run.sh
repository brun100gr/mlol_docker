# Create container
# docker build -t mlol-reader .

# Graphical interface
xhost +local:docker

# Start container
#docker run -it --rm \
#    --device /dev/fuse \
#    --cap-add SYS_ADMIN \
#    -e DISPLAY=$DISPLAY \
#    -e FAKETIME="2028-01-01 12:00:00" \
#    -v /tmp/.X11-unix:/tmp/.X11-unix \
#    -v /home/ictadmin/.config/HorizonsUnlimited.MLOLEbookReader:/root/.config/HorizonsUnlimited.MLOLEbookReader \
#    mlol-reader

# Start container
docker run -it --rm \
    --device /dev/fuse \
    --cap-add SYS_ADMIN \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix \
    -v /home/ictadmin/.config/HorizonsUnlimited.MLOLEbookReader:/root/.config/HorizonsUnlimited.MLOLEbookReader \
    mlol-reader

