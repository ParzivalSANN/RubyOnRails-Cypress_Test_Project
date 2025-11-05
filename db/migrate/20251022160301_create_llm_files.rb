class CreateUsers < ActiveRecord::Migration[8.0]

  def change
    create_table :llm_files do |t|
      t.string :file_type
      t.string :status
      t.text :raw_content
      t.references :knowledge_source, null: false, foreign_key: true

      t.timestamps
    end
  end
end
