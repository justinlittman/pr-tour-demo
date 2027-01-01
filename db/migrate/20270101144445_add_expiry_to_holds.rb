class AddExpiryToHolds < ActiveRecord::Migration[8.1]
  def change
    add_column :holds, :expires_at, :datetime
    add_column :holds, :expired_at, :datetime
    add_index :holds, :expires_at
  end
end
