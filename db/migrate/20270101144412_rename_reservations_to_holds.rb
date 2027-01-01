class RenameReservationsToHolds < ActiveRecord::Migration[8.1]
  def change
    rename_table :reservations, :holds
  end
end
