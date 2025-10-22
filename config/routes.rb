Rails.application.routes.draw do

  # API'lerimizi 'api' ve 'v1' (versiyon 1) isim alanı altına alıyoruz.
  # Bu, gelecekte v2, v3 gibi versiyonlar eklemeyi kolaylaştırır.
  namespace :api do
    namespace :v1 do
      get "hello/index"

      get '/hello', to: 'hello#index' # GET /api/v1/hello isteğini HelloController'daki index metoduna yönlendir

      # Kullanıcı endpoint'leri: /api/v1/users/1
      # API Anahtarı ve Bilgi Kaynağı endpoint'leri User'a bağlı (nested):
      # /api/v1/users/1/api_keys
      # /api/v1/users/1/knowledge_sources
      resources :users, only: [:show, :create] do
        resources :api_keys, only: [:index, :create, :destroy]
        resources :knowledge_sources, only: [:index, :create] 
      end

      # Bilgi Kaynağı endpoint'leri (detay, güncelleme, silme): /api/v1/knowledge_sources/1
      # LLM Dosyası endpoint'leri Bilgi Kaynağı'na bağlı:
      # /api/v1/knowledge_sources/1/llm_files
      resources :knowledge_sources, only: [:show, :update, :destroy] do
        resources :llm_files, only: [:index, :create]
      end

      # LLM Dosyası endpoint'leri (detay, güncelleme, silme): /api/v1/llm_files/1
      # İçerik Parçası endpoint'leri LLM Dosyası'na bağlı:
      # /api/v1/llm_files/1/content_chunks
      resources :llm_files, only: [:show, :update, :destroy] do
         resources :content_chunks, only: [:index, :create]
      end

      # İçerik Parçası endpoint'leri (detay, güncelleme, silme): /api/v1/content_chunks/1
      resources :content_chunks, only: [:show, :update, :destroy]

    end
  end
end

# Yukarıdaki kodlar sırayla aşağıdaki işlevleri yerine getirir:
# 1. API rotalarını 'api' ve 'v1' isim alanları altında organize eder.
# 2. Kullanıcılar için CRUD işlemlerini tanımlar ve kullanıcıya bağlı API anahtarları ve bilgi kaynakları için iç içe geçmiş rotalar oluşturur.
# 3. Bilgi kaynakları için CRUD işlemlerini tanımlar ve bilgi kaynağına bağlı LLM dosyaları için iç içe geçmiş rotalar oluşturur.
# 4. LLM dosyaları için CRUD işlemlerini tanımlar ve LLM dosyasına bağlı içerik parçaları için iç içe geçmiş rotalar oluşturur.
# 5. İçerik parçaları için CRUD işlemlerini tanımlar. Bu yapı, API'nin hiyerarşik ilişkilerini ve kaynak yönetimini açıkça yansıtır ve gelecekteki genişletmeler için esneklik sağlar.