class KnowledgeSource < ApplicationRecord
  belongs_to :user
  # Bir Bilgi Kaynağının birden fazla LLM dosyası olabilir. Kaynak silinirse dosyalar da silinir.
  has_many :llm_files, dependent: :destroy
end
