#!/bin/bash

set -e

apt-get update

apt-get install -y --no-install-recommends \
7zip-rar \
ansible \
apt-transport-https \
astyle \
bash-completion \
bc \
bluefish \
bridge-utils \
build-essential \
ca-certificates \
calc \
cgdb \
chaosreader \
cmake \
cmark-gfm \
colordiff \
colortail \
cscope \
curl \
ddd \
dhex \
diffstat \
dnsutils \
dos2unix \
doxygen \
dtach \
eterm \
ethtool \
evince \
file \
firefox \
flatpak \
galculator \
gdb \
gdu \
geany \
gedit \
gftp \
ghex \
gimp \
git \
gitk \
gkrellm \
gnupg2 \
hping3 \
htop \
hexcompare \
hexcurse \
hexdiff \
hexedit \
hexer \
iftop \
inetutils-traceroute \
iperf \
iperf3 \
iproute2 \
iputils-ping \
jq \
kitty \
kmod \
lbzip2 \
less \
lft \
lftp \
lrzip \
libcurl4-openssl-dev \
libczmq-dev \
libevent-dev \
libgcrypt20-dev \
libhiredis-dev \
libmicrohttpd-dev \
libnet1-dev \
libnet1-doc \
libpcap-dev \
libsqlite3-dev \
libssl-dev \
libxml2-dev \
libzmq3-dev \
libreoffice \
lintian \
lsof \
maim \
man \
mc \
mdp \
moreutils \
mosh \
most \
mtr-tiny \
nano \
nbd-client \
ncat \
ncdu \
ndiff \
nedit \
net-tools \
netcat-openbsd \
netrw \
nfdump \
ngrep \
nload \
nmap \
nmon \
nnn \
openssh-client \
p0f \
pandoc \
parallel \
patch \
pbzip2 \
pigz \
pinentry-gtk2 \
pixz \
plzip \
psmisc \
pv \
recordmydesktop \
redir \
rpm \
rpmlint \
rsync \
run-one \
rust-markdown \
sakura \
screen \
scrot \
shellcheck \
silversearcher-ag \
socat \
software-properties-common \
sqlite3 \
sshfs \
strace \
subversion \
sudo \
taskwarrior \
tcpdump \
tcpflow \
tcpstat \
tcptraceroute \
telnet \
terminator \
terminology \
tig \
tigervnc-viewer \
tmux \
traceroute \
tree \
tshark \
tzdata \
uftrace \
unar \
universal-ctags \
unzip \
uuid-dev \
uuid-runtime \
valgrind \
vbindiff \
vim \
vim-gtk3 \
wget \
wireshark \
x11-apps \
xdotool \
xfe \
xterm \
xxd \
xxhash \
yamllint \
yaru-theme-icon \
zip \
zlib1g-dev \
zstd libzstd-dev

# DISABLED 260929
# ntopng

apt-get install -y --no-install-recommends thonny python3-pip python3-venv python3-dev

# rm /usr/lib/python3*/EXTERNALLY-MANAGED
# pip3 install --user -r /install/requirements.txt

python3 -m venv /opt/venv
/opt/venv/bin/pip install -r /install/requirements.txt
# Runtime VIRTUAL_ENV/PATH for /opt/venv are set in conf/etc_bash_bashrc (-> /etc/bash.bashrc), not /etc/profile.d: desktop terminals are non-login shells.

ln -s /usr/bin/libreoffice /usr/bin/LO

apt-get clean

rm -rf /var/lib/apt/lists/* /var/tmp/* /tmp/*
