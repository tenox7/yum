# yum

The yum and dnf repository of tenox7's programs, for Fedora, RHEL and its relatives, and openSUSE (x86_64, aarch64).

Fedora, RHEL, AlmaLinux, Rocky Linux:

```
sudo curl -fsSL -o /etc/yum.repos.d/tenox7.repo https://tenox7.github.io/yum/tenox7.repo
sudo dnf install neopine
```

openSUSE:

```
sudo zypper addrepo https://tenox7.github.io/yum/tenox7.repo
sudo zypper install neopine
```

| Package | What |
|---|---|
| [neopine](https://github.com/tenox7/neopine) | Terminal email client that looks and works like Pine and Alpine |

Key: `80AC C495 4949 048B 44DA  0D79 B237 A907 715F A97F`

`update.sh` makes this repository again from the newest releases. Its history is not kept.
