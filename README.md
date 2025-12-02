# IELTS 2295 - AI O'quv Platformasi 🎓

To'liq ishlaydigan IELTS o'quv platformasi - Supabase, OpenAI, Gemini integratsiyasi bilan.

## 🚀 Tezkor boshlash

1. `index.html` faylini brauzerda oching
2. F12 > Console ni oching - barcha API keylar tekshiriladi
3. AI Chat sahifasiga boring va sinab ko'ring!

---

## ✅ Joylashtirilgan API Keylar

| API | Status |
|-----|--------|
| **Supabase URL** | ✅ `https://myivpoowhegxqrcylmpy.supabase.co` |
| **Supabase Anon Key** | ✅ Ulangan |
| **OpenAI Key** | ✅ Ulangan |
| **Gemini Key** | ✅ Ulangan |

---

## 🗄️ Supabase Database

### Database jadvallari yaratilgan:
- ✅ `users` - Foydalanuvchilar
- ✅ `materials` - Materiallar (video, audio, PDF)
- ✅ `invite_codes` - Invite kodlar
- ✅ `chat_history` - AI chat tarixi
- ✅ `test_results` - Test natijalari
- ✅ `rooms` - Live session xonalari

### Storage Bucket:
- ✅ `uploads` - Fayl yuklash uchun

---

## 🔧 Ishlaydigan funksiyalar

### ✅ Authentication:
- Supabase Auth (Sign Up / Login)
- Local Storage fallback (offline mode)
- Owner email avtomatik test user yaratadi

### ✅ AI Chat:
- OpenAI ChatGPT (asosiy)
- Gemini (zaxira)
- Avtomatik fallback
- Timeout va retry logic

### ✅ Database:
- CRUD operations
- Realtime updates
- Local Storage fallback

### ✅ Materials:
- Video/Audio/PDF yuklash
- Supabase Storage
- Local Storage fallback

### ✅ Live Sessions:
- Jitsi integratsiyasi
- Invite kodlar
- Admin controls

---

## 📂 Papka strukturasi

```
islomkhoja2595/
├── api/
│   ├── auth/
│   │   ├── email.js
│   │   └── google.js
│   ├── chat.js
│   ├── invite.js
│   └── materials.js
├── index.html          ← Asosiy fayl (Barcha API keylar ulangan)
├── supabase-schema.sql ← Database schema
├── rooms-table.sql     ← Rooms jadvali
├── package.json
├── vercel.json
└── README.md
```

---

## 🎯 Tekshirish

### 1. Console da ko'rasiz:
```
✅ Supabase client yaratildi
✅ Supabase ulandi - URL va Anon Key ishlayapti!
✅ Database jadvallari mavjud va ishlayapti!
✅ OpenAI API ishlayapti!
✅ Gemini API ishlayapti!
```

### 2. AI Chat:
- OpenAI sinab ko'riladi
- Agar xatolik bo'lsa, avtomatik Gemini ishlatiladi
- Aniq xatolik xabarlari

### 3. Login:
- Supabase Auth sinab ko'riladi
- Agar ishlamasa, Local Storage ishlatiladi
- Owner email avtomatik test user yaratadi

---

## 🔑 Owner Email

**Email:** `islamettiboev@gmail.com`

Bu email bilan kirishga harakat qilsangiz:
- Avtomatik test user yaratiladi (Local Storage)
- Admin panel ochiladi
- Barcha funksiyalar ishlaydi

---

## 💡 Muammo hal qilish

### AI Chat "Failed to fetch":
- Internet aloqasini tekshiring
- VPN ishlatib ko'ring
- Console da aniq xatolik ko'rsatiladi

### Login "Invalid credentials":
- Avval ro'yxatdan o'ting (Sign Up)
- Yoki Owner email bilan kirishga harakat qiling

### Supabase ulanmagan:
- Console da aniq xatolik ko'rsatiladi
- Database jadvallari yaratilmagan bo'lishi mumkin
- `supabase-schema.sql` ni run qiling

---

## 🚀 Deploy

### Vercel:
```bash
cd islomkhoja2595
vercel --prod
```

### Environment Variables (Vercel):
```
SUPABASE_URL=https://myivpoowhegxqrcylmpy.supabase.co
SUPABASE_ANON_KEY=eyJhbGciOiJIUzI1NiIs...
OPENAI_KEY=sk-proj-...
GEMINI_KEY=AIzaSyC7zcMNz5IbTsuIc9DqwCiucEe43El0RXQ
```

---

## ✨ Xususiyatlar

- ✅ To'liq Supabase integratsiyasi
- ✅ OpenAI ChatGPT + Gemini AI
- ✅ Local Storage fallback (offline mode)
- ✅ Realtime updates
- ✅ Error handling va retry logic
- ✅ Admin panel
- ✅ Material upload
- ✅ Live sessions (Jitsi)
- ✅ Test system

---

**Tayyor va ishlayapti!** 🎉
