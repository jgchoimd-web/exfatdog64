# exfatdog64

Fatdog64에 개발/편의 기능을 추가하기 위한 간단한 커스터마이즈 스크립트입니다.

## 포함 내용

- `gcc`, `make`, `vim` 설치
- 추가 유틸리티: `git`, `curl`, `wget`, `htop`, `ripgrep`
- 편의 쉘 설정 적용
  - `ll`, `la`, `l` 등의 alias
  - `grep` 컬러 출력
  - `EDITOR`/`VISUAL`을 `vim`으로 설정
  - 간단한 프롬프트 개선

## 사용 방법

```bash
chmod +x exfatbog64-setup.sh
sudo ./exfatbog64-setup.sh
```

적용 후 새 터미널을 열거나 아래를 실행하세요.

```bash
source /etc/profile.d/exfatbog64.sh
```
