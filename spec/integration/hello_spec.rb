# spec/integration/hello_spec.rb
require 'swagger_helper'

RSpec.describe 'API V1 Hello', type: :request do

  path '/api/v1/hello' do

    get('Say Hello') do
      tags 'Hello' # Swagger UI'da gruplama için etiket
      produces 'application/json' # Yanıt formatı

      response(200, 'successful') do
        schema type: :object, # Dönen JSON'un yapısı
               properties: {
                 message: { type: :string, example: 'Merhaba Dünya!' }
               },
               required: [ 'message' ] # message alanı zorunlu

        after do |example|
          example.metadata[:response][:content] = {
            'application/json' => {
              examples: {
                test_example: { # Örnek bir yanıt
                  value: JSON.parse(response.body, symbolize_names: true)
                }
              }
            }
          }
        end

        # Bu, isteği gerçekten çalıştırıp yanıtı kontrol eder (isteğe bağlı ama iyi pratik)
        run_test! do |response|
          data = JSON.parse(response.body)
          expect(data['message']).to eq('Merhaba Dünya!')
        end
      end
    end
  end
end