# frozen_string_literal: true

# API V1 altında API Anahtarı işlemleri için controller
class Api::V1::ApiKeysController < ApplicationController
  before_action :set_user # Bu controller'daki tüm işlemler bir kullanıcıya bağlıdır

  # GET /api/v1/users/:user_id/api_keys
  # Belirli bir kullanıcının tüm API anahtarlarını listeler
  def index
    render json: @user.api_keys
  end

  # POST /api/v1/users/:user_id/api_keys
  # Belirli bir kullanıcı için yeni bir API anahtarı oluşturur
  def create
    # Basit bir token oluşturma (gerçek uygulamada daha güvenli bir yöntem kullanın)
    token = SecureRandom.hex(32) 
    @api_key = @user.api_keys.build(token: token)

    if @api_key.save
      render json: @api_key, status: :created
    else
      render json: @api_key.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/users/:user_id/api_keys/:id
  # Belirli bir API anahtarını siler
  def destroy
    @api_key = @user.api_keys.find(params[:id])
    @api_key.destroy
    render json: { message: 'API Anahtarı başarıyla silindi.' }, status: :ok
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end

  # ApiKey için Strong Parameters'a gerek yok çünkü token'ı biz üretiyoruz.
end