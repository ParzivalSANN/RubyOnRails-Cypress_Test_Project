# frozen_string_literal: true

# API V1 altında Bilgi Kaynağı işlemleri için controller
class Api::V1::KnowledgeSourcesController < ApplicationController
  # :index ve :create işlemleri bir kullanıcıya bağlı (/users/:user_id/...)
  before_action :set_user, only: [:index, :create] 
  # Diğer işlemler doğrudan kaynağa bağlı (/knowledge_sources/:id/...)
  before_action :set_knowledge_source, only: [:show, :update, :destroy] 

  # GET /api/v1/users/:user_id/knowledge_sources
  # Belirli bir kullanıcının kaynaklarını listeler
  def index
    render json: @user.knowledge_sources
  end

  # GET /api/v1/knowledge_sources/:id
  # Belirli bir kaynağı ve ilişkili LLM dosyalarını gösterir
  def show
    render json: @knowledge_source, include: :llm_files
  end

  # POST /api/v1/users/:user_id/knowledge_sources
  # Yeni bir bilgi kaynağı oluşturur
  def create
    @source = @user.knowledge_sources.build(source_params)
    if @source.save
      render json: @source, status: :created
    else
      render json: @source.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /api/v1/knowledge_sources/:id
  # Belirli bir kaynağı günceller
  def update
    if @knowledge_source.update(source_params)
      render json: @knowledge_source
    else
      render json: @knowledge_source.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/knowledge_sources/:id
  # Belirli bir kaynağı siler
  def destroy
    @knowledge_source.destroy
    render json: { message: 'Bilgi Kaynağı başarıyla silindi.' }, status: :ok
  end

  private

  def set_user
    @user = User.find(params[:user_id])
  end

  def set_knowledge_source
    @knowledge_source = KnowledgeSource.find(params[:id])
  end

  # Güvenlik: Sadece bu alanların güncellenmesine/oluşturulmasına izin ver
  def source_params
    params.require(:knowledge_source).permit(:name, :source_url, :status)
  end
end