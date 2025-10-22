# frozen_string_literal: true

# API V1 altında Kullanıcı işlemleri için controller
class Api::V1::UsersController < ApplicationController
  before_action :set_user, only: [:show]

  # GET /api/v1/users/:id
  # Belirli bir kullanıcıyı gösterir (ilişkili kaynakları dahil ederek)
  def show
    render json: @user, include: %i[api_keys knowledge_sources]
  end

  # POST /api/v1/users
  # Yeni bir kullanıcı oluşturur (örn: kayıt olma)
  def create
    @user = User.new(user_params)

    if @user.save
      # Başarılı olursa 201 Created durumu ve kullanıcı bilgisi döner
      render json: @user, status: :created 
    else
      # Başarısız olursa 422 Unprocessable Entity durumu ve hataları döner
      render json: @user.errors, status: :unprocessable_entity 
    end
  end

  private

  # Tekrarlanan kodu önlemek için (DRY): Kullanıcıyı ID'ye göre bulur
  def set_user
    @user = User.find(params[:id])
  end

  # Güvenlik önlemi (Strong Parameters): Sadece izin verilen parametrelerin geçmesini sağlar
  def user_params
    params.require(:user).permit(:name, :email, :password)
    # Not: :password, has_secure_password tarafından otomatik olarak :password_digest'e çevrilir
  end
end