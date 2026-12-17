# Student Space — ระบบประวัติส่วนตัวและจัดเก็บเอกสารนักศึกษา

เว็บไซต์มี 3 หน้าจอหลัก: Login, Profile และ Files

## วิธีเปิดใช้งาน
1. เปิดโฟลเดอร์ด้วย Visual Studio Code
2. เปิด index.html ด้วย Live Server (หรือนำขึ้น GitHub Pages)

## การเข้าสู่ระบบ
- ล็อกอินด้วย **อีเมลและรหัสผ่าน** ผ่าน Supabase Authentication
- จัดการบัญชีและรหัสผ่านได้ที่ Supabase Dashboard > Authentication > Users
- สิทธิ์ Admin กำหนดด้วย app_metadata.role = "admin" ของผู้ใช้ใน Supabase เท่านั้น
  (การซ่อน/แสดงแผง Admin ในหน้าเว็บเป็นเพียง UI การควบคุมสิทธิ์จริงอยู่ที่ RLS ของฐานข้อมูล)

## การตั้งค่า
- config.js เก็บ Project URL และ Publishable key (เปิดเผยฝั่งเว็บได้เมื่อเปิด RLS แล้ว)
- ห้ามใส่ secret key / service_role key / Database Password ในไฟล์ใด ๆ ของ repository

## สถานะปัจจุบัน
ข้อมูลโปรไฟล์ รายการเอกสาร และรายชื่อนักศึกษาในหน้าเว็บยังเป็นข้อมูลตัวอย่าง
ยังไม่ได้เชื่อมกับตารางใน Supabase

โครงสร้างตารางและนโยบาย RLS ดูที่ supabase_schema.sql
