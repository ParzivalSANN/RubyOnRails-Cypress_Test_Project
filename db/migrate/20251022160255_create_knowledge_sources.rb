class CreateKnowledgeSources < ActiveRecord::Migration[8.2]
  def change
    create_table :knowledge_sources do |t|
      t.string :name
      t.string :source_url
      t.string :status
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
  end
end
