# Nginx 배포

## Docker 사용
```bash
docker build -t yuyeong-web .
docker run -d --name yuyeong-web --restart unless-stopped -p 80:80 yuyeong-web
```

## 일반 Nginx에 직접 배포
```bash
corepack enable
pnpm install --frozen-lockfile
pnpm build
sudo mkdir -p /var/www/yuyeong
sudo cp -a dist/. /var/www/yuyeong/
```

Nginx 서버 블록 예시:
```nginx
server {
    listen 80;
    server_name example.com www.example.com;
    root /var/www/yuyeong;
    index index.html;

    location / {
        try_files $uri $uri/ =404;
    }

    location ~* \\.(?:css|js|mjs|svg|png|jpg|jpeg|webp|ico|woff2?)$ {
        try_files $uri =404;
        expires 30d;
        add_header Cache-Control "public, max-age=2592000, immutable";
    }
}
```

설정 파일을 `/etc/nginx/sites-available/yuyeong`에 저장한 뒤:
```bash
sudo ln -s /etc/nginx/sites-available/yuyeong /etc/nginx/sites-enabled/yuyeong
sudo nginx -t
sudo systemctl reload nginx
```

`example.com`은 실제 도메인으로 바꾸세요. HTTPS는 DNS가 서버를 가리키도록 설정한 뒤 Certbot 등으로 별도 적용하세요.
