# This file is auto-generated from the current state of the database. Instead
# of editing this file, please use the migrations feature of Active Record to
# incrementally modify your database, and then regenerate this schema definition.
#
# This file is the source Rails uses to define your schema when running `bin/rails
# db:schema:load`. When creating a new database, `bin/rails db:schema:load` tends to
# be faster and is potentially less error prone than running all of your
# migrations from scratch. Old migrations may fail to apply correctly if those
# migrations use external dependencies or application code.
#
# It's strongly recommended that you check this file into your version control system.

ActiveRecord::Schema[8.0].define(version: 2025_11_04_085145) do
  create_table "api_keys", force: :cascade do |t|
    t.string "token"
    t.datetime "last_used_at"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["token"], name: "index_api_keys_on_token", unique: true
    t.index ["user_id"], name: "index_api_keys_on_user_id"
  end

  create_table "content_chunks", force: :cascade do |t|
    t.string "chunk_type"
    t.text "content_md"
    t.integer "llm_file_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["llm_file_id"], name: "index_content_chunks_on_llm_file_id"
  end

  create_table "knowledge_sources", force: :cascade do |t|
    t.string "name"
    t.string "source_url"
    t.string "status"
    t.integer "user_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["user_id"], name: "index_knowledge_sources_on_user_id"
  end

  create_table "llm_files", force: :cascade do |t|
    t.string "file_type"
    t.string "status"
    t.text "raw_content"
    t.integer "knowledge_source_id", null: false
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["knowledge_source_id"], name: "index_llm_files_on_knowledge_source_id"
  end

  create_table "posts", force: :cascade do |t|
    t.string "title"
    t.text "body"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
  end

  create_table "users", force: :cascade do |t|
    t.string "email"
    t.string "name"
    t.string "password_digest"
    t.datetime "created_at", null: false
    t.datetime "updated_at", null: false
    t.index ["email"], name: "index_users_on_email", unique: true
  end

  add_foreign_key "api_keys", "users"
  add_foreign_key "content_chunks", "llm_files"
  add_foreign_key "knowledge_sources", "users"
  add_foreign_key "llm_files", "knowledge_sources"
end
