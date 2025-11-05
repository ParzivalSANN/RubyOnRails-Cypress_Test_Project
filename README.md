# Full-Stack Bilgi Kaynağı Yönetim Platformu (Ruby on Rails & React)

Bu proje, Ruby on Rails ile geliştirilmiş bir backend API'ı ile React kullanılarak oluşturulmuş modern bir frontend arayüzünü bir araya getiren tam kapsamlı (full-stack) bir web uygulamasıdır. Uygulamanın temel amacı, kullanıcıların LLM (Büyük Dil Modeli) tabanlı sistemler için bilgi kaynaklarını (`KnowledgeSource`) ve bu kaynaklara ait dosyaları (`LlmFile`) yönetmesini sağlamaktır.

Proje, TDD (Test-Driven Development) prensipleriyle geliştirilmiş olup, backend API'ı RSpec ve Swagger ile, frontend ise Cypress ile uçtan uca test edilmiştir.

---

## 🚀 Temel Özellikler

-   **Kullanıcı Yönetimi:** Sisteme kullanıcı kaydı ve girişi.
-   **Bilgi Kaynağı (Knowledge Source) Yönetimi:**
    -   Yeni bilgi kaynakları (URL, doküman vb.) oluşturma, listeleme, güncelleme ve silme (CRUD).
-   **LLM Dosya (LlmFile) Yönetimi:**
    -   Her bilgi kaynağına bağlı dosyaları yükleme ve yönetme.
-   **API Anahtar Yönetimi:**
    -   Harici servislerin güvenli entegrasyonu için API anahtarları oluşturma ve silme.
-   **RESTful API:** Endüstri standartlarına uygun, versiyonlanmış (`/api/v1`) ve temiz bir API mimarisi.
-   **Test Odaklı Geliştirme:**
    -   **Backend:** RSpec ile birim ve entegrasyon testleri.
    -   **API Dokümantasyonu:** Swagger (Rswag) ile otomatik oluşturulan interaktif API dokümantasyonu.
    -   **Frontend:** Cypress ile kritik kullanıcı akışları için E2E (Uçtan Uca) test senaryoları.

---

## 🔧 Teknoloji Mimarisi

### Backend (sdp_api)

-   **Framework:** Ruby on Rails
-   **Dil:** Ruby
-   **API Tasarımı:** RESTful API
-   **Test:** RSpec
-   **API Dokümantasyonu:** Rswag (Swagger)
-   **Veritabanı:** PostgreSQL (veya SQLite)

### Frontend (frontend)

-   **Kütüphane:** React
-   **Dil:** JavaScript / JSX
-   **Stil:** Tailwind CSS
-   **Paket Yöneticisi:** npm

### Test & Otomasyon

-   **E2E Test:** Cypress
-   **Versiyon Kontrol:** Git & GitHub

---

## ⚙️ Kurulum ve Başlatma

Projeyi yerel makinenizde çalıştırmak için aşağıdaki adımları izleyin.

### 1. Backend API (Ruby on Rails)

```bash
# Proje dizinine gidin
cd sdp_api

# Gerekli gem'leri yükleyin
bundle install

# Veritabanını oluşturun ve şemayı yükleyin
rails db:create
rails db:migrate

# Sunucuyu başlatın (varsayılan olarak http://localhost:3000)
rails s
2. Frontend (React)
# Frontend klasörüne gidin
cd frontend

# Gerekli paketleri yükleyin
npm install

# Geliştirme sunucusunu başlatın (varsayılan olarak http://localhost:3001 veya başka bir port)
npm start

Artık uygulama tarayıcınızda çalışmaya hazır!

📄 API Dokümantasyonu
Projenin API endpoint'leri, Rswag kullanılarak Swagger UI üzerinde belgelenmiştir. Backend sunucusu çalışırken aşağıdaki adrese giderek tüm endpoint'leri inceleyebilir ve doğrudan tarayıcı üzerinden test edebilirsiniz:

➡️ http://localhost:3000/api-docs

✅ Testleri Çalıştırma
Backend Testleri (RSpec)
bash
# Ana dizindeyken RSpec testlerini çalıştırın
rspec
Frontend E2E Testleri (Cypress)
bash
 Show full code block 
# Frontend dizinine gidin
cd frontend

# Cypress test arayüzünü açmak için:
npx cypress open

# Testleri komut satırında çalıştırmak için:
npx cypress run
🙏 Teşekkür
Bu projenin gelişim sürecindeki değerli rehberlikleri ve destekleri için hocalarım Nurettin Şenyer ve Ömer DURMUŞ'a teşekkür ederim.


### Adım 3: Dosyayı GitHub'a Gönderme

`README.md` dosyasını düzenledikten sonra, değişiklikleri GitHub reponuza göndermeniz yeterlidir.

```bash
# Değişiklikleri staging alanına ekle
git add README.md

# Değişiklikleri commit'le
git commit -m "docs: README dosyasını detaylı olarak güncellendi"

# GitHub'a gönder
git push
