sudo podman run -it --rm --privileged --platform linux/arm/v7 \
    --device /dev/snd \
    --net=host \
    --volume /var/run/dbus:/var/run/dbus \
    airfoil-speakers
