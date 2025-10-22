class CreateApiKeys < ActiveRecord::Migration[8.2]
  def change
    create_table :api_keys do |t|
      t.string :token
      t.datetime :last_used_at
      t.references :user, null: false, foreign_key: true

      t.timestamps
    end
    add_index :api_keys, :token, unique: true
  end
end
