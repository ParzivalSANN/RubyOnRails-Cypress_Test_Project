module Api
  module V1
    class TestingSupportController < ApplicationController
      def clean_database
        DatabaseCleaner.clean_with(:truncation)
        render json: { status: 'ok' }
      end
    end
  end
end
