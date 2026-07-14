# ใช้ Node.js เวอร์ชัน 24 ตามที่ต้องการ
FROM node:24-alpine

# สร้างโฟลเดอร์ทำงานใน Container
WORKDIR /usr/src/app

# คัดลอกไฟล์ package.json เพื่อติดตั้ง dependencies
COPY package*.json ./

# ติดตั้ง package ทั้งหมด
RUN npm install

# คัดลอกซอร์สโค้ดทั้งหมดในโปรเจกต์เข้าไป
COPY . .

# เปิดพอร์ต 3000 ของ Container
EXPOSE 3000

# สั่งรันแอปพลิเคชัน
CMD ["node", "src/server.js"]
