class ChangeRewardToStringInRequests < ActiveRecord::Migration[7.1]
  def change
    change_column :requests, :reward, :string
  end
end
