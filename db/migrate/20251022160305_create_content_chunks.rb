class CreateContentChunks < ActiveRecord::Migration[8.2]
  def change
    create_table :content_chunks do |t|
      t.string :chunk_type
      t.text :content_md
      t.references :llm_file, null: false, foreign_key: true

      t.timestamps
    end
  end
end
