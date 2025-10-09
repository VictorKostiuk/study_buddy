class RemoveTagIdFromRequests < ActiveRecord::Migration[7.1]
  def change
    remove_column :requests, :tag_id, :integer
  end
end
