# linuxmaster-lab

리눅스마스터 1급 시험 대비를 위한 Docker 기반 실습 환경입니다.

Rocky Linux 8.8를 기반으로 시험 범위에 해당하는 주요 패키지(NFS, Samba, vsftpd, DNS, DHCP, iptables 등)가 포함되어 있습니다.

## 바로 사용하기

GitHub Actions로 빌드된 이미지를 GHCR에서 직접 pull할 수 있습니다.

```bash
docker pull ghcr.io/jinmugo/linuxmaster:latest
docker run -it --privileged ghcr.io/jinmugo/linuxmaster:latest /bin/bash
```

이미지는 매주 월요일 자동으로 최신 패키지 버전으로 재빌드됩니다.

## 직접 빌드하기

```bash
bash build.sh
```

`build.sh`는 빌드 시마다 Apache, APR, APR-util, Linux 커널의 최신 버전을 자동으로 조회하여 빌드합니다.

## 실행

```bash
docker run -it --privileged linuxmaster /bin/bash
```

## 참고

- [unstable-code/ShellScript — linuxmaster](https://github.com/unstable-code/ShellScript/tree/master/Universal/Docker/linuxmaster)
