sudo ip tuntap add dev tap0 mode tap
ip tuntap

sudo ip link set tap0 up

sudo ip addr add 10.0.0.1/24 dev tap0 

sudo sysctl -w net.ipv4.ip_forward=1

# Set up to forward packets from tap0 interface to internet
sudo iptables -A FORWARD -i tap0 -o wlp2s0 -j ACCEPT

sudo iptables -L FORWARD -n -v 

# Set up to forward packets from internet to tap0 interface
sudo iptables -A FORWARD -i wlp2s0 -o tap0 -m conntrack --ctstate ESTABLISHED,RELATED -j ACCEPT