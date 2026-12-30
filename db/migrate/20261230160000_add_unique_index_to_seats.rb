class AddUniqueIndexToSeats < ActiveRecord::Migration[5.0]
  def change
    add_index :seats, [:book_id, :row_col], unique: true
  end
end
