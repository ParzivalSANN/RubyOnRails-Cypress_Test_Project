# frozen_string_literal: true

# API V1 altında İçerik Parçası işlemleri için controller
class Api::V1::ContentChunksController < ApplicationController
  before_action :set_llm_file, only: [:index, :create]
  before_action :set_content_chunk, only: [:show, :update, :destroy]

  # GET /api/v1/llm_files/:llm_file_id/content_chunks
  # Belirli bir LLM dosyasının içerik parçalarını listeler
  def index
    render json: @llm_file.content_chunks
  end

  # GET /api/v1/content_chunks/:id
  # Belirli bir içerik parçasını gösterir
  def show
    render json: @content_chunk
  end

  # POST /api/v1/llm_files/:llm_file_id/content_chunks
  # Yeni bir içerik parçası oluşturur
  def create
    @content_chunk = @llm_file.content_chunks.build(content_chunk_params)
    if @content_chunk.save
      render json: @content_chunk, status: :created
    else
      render json: @content_chunk.errors, status: :unprocessable_entity
    end
  end

  # PATCH/PUT /api/v1/content_chunks/:id
  # Belirli bir içerik parçasını günceller
  def update
    if @content_chunk.update(content_chunk_params)
      render json: @content_chunk
    else
      render json: @content_chunk.errors, status: :unprocessable_entity
    end
  end

  # DELETE /api/v1/content_chunks/:id
  # Belirli bir içerik parçasını siler
  def destroy
    @content_chunk.destroy
    render json: { message: 'İçerik Parçası başarıyla silindi.' }, status: :ok
  end

  private

  def set_llm_file
    @llm_file = LlmFile.find(params[:llm_file_id])
  end

  def set_content_chunk
    @content_chunk = ContentChunk.find(params[:id])
  end

  def content_chunk_params
    params.require(:content_chunk).permit(:chunk_type, :content_md) 
    # :vector_embedding alanını şimdilik dışarıda bırakıyoruz, o ayrı bir işlemle doldurulur.
  end
end