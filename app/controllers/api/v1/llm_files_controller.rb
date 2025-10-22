# frozen_string_literal: true

# API V1 altında LLM Dosyası işlemleri için controller
class Api::V1::LlmFilesController < ApplicationController
  before_action :set_knowledge_source, only: [:index, :create]
  before_action :set_llm_file, only: [:show, :update, :destroy]

  # GET /api/v1/knowledge_sources/:knowledge_source_id/llm_files
  # Belirli bir kaynağın LLM dosyalarını listeler
  def index
    render json: @knowledge_source.llm_files
  end

  # GET /api/v1/llm_files/:id
  # Belirli bir LLM dosyasını ve içerik parçalarını gösterir
  def show
    render json: @llm_file, include: :content_chunks
  end

  # POST /api/v1/knowledge_sources/:knowledge_source_id/llm_files
  # Yeni bir LLM dosyası oluşturur/yükler
  def create
    @llm_file = @knowledge_source.llm_files.build(llm_file_params)
    if @llm_file.save
      render json: @llm_file, status: :created
    else
      render json: @llm_file.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /api/v1/llm_files/:id
  # Belirli bir LLM dosyasını günceller
  def update
    if @llm_file.update(llm_file_params)
      render json: @llm_file
    else
      render json: @llm_file.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/llm_files/:id
  # Belirli bir LLM dosyasını siler
  def destroy
    @llm_file.destroy
    render json: { message: 'LLM Dosyası başarıyla silindi.' }, status: :ok
  end

  private

  def set_knowledge_source
    @knowledge_source = KnowledgeSource.find(params[:knowledge_source_id])
  end

  def set_llm_file
    @llm_file = LlmFile.find(params[:id])
  end

  def llm_file_params
    params.require(:llm_file).permit(:file_type, :status, :raw_content)
  end
end