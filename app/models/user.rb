class User < ApplicationRecord
  # Parola şifreleme mekanizmasını (bcrypt gem'i sayesinde) ekler
  has_secure_password 

  # Bir kullanıcının birden fazla API anahtarı olabilir. Kullanıcı silinirse anahtarları da silinir.
  has_many :api_keys, dependent: :destroy

  # Bir kullanıcının birden fazla Bilgi Kaynağı olabilir. Kullanıcı silinirse kaynakları da silinir.
  has_many :knowledge_sources, dependent: :destroy
end