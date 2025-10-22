# frozen_string_literal: true

# Basit bir "Merhaba" mesajı döndüren controller
class Api::V1::HelloController < ApplicationController
  # GET /api/v1/hello
  def index
    render json: { message: "Merhaba Dünya!"}, status: :ok
  end
end