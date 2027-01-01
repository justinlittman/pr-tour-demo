class CreateReservations < ActiveRecord::Migration[8.1]
  def change
    create_table :reservations do |t|
      t.references :book, null: false, foreign_key: true
      t.references :member, null: false, foreign_key: true
      t.integer :position
      t.datetime :notified_at
      t.datetime :fulfilled_at

      t.timestamps
    end
  end
end
