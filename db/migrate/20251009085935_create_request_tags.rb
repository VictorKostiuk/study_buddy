class CreateRequestTags < ActiveRecord::Migration[7.1]
  def change
    create_table :request_tags do |t|
      t.references :request, null: false, foreign_key: true
      t.references :tag, null: false, foreign_key: true

      t.timestamps
    end

    add_index :request_tags, [:request_id, :tag_id], unique: true
  end
end
