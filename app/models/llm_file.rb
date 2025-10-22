class LlmFile < ApplicationRecord
  belongs_to :knowledge_source
# Bir LLM Dosyasının birden fazla İçerik Parçası olabilir. Dosya silinirse parçalar da silinir.
  has_many :content_chunks, dependent: :destroy
end
