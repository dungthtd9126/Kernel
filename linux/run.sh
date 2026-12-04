qemu-system-i386 \
    -enable-kvm \
    -kernel bzImage \
    -initrd initramfs.gz \
    -append "console=ttyS0" \
    -device e1000,netdev=n1 \
    -netdev tap,id=n1,ifname=tap0,script=no,downscript=no \
    -nographic 