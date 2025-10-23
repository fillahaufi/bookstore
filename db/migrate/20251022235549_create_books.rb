class CreateBooks < ActiveRecord::Migration[8.1]
  def change
    create_table :books do |t|
      t.string :title, null: false
      t.string :author, null: false
      t.text :description
      t.date :published_on
      t.decimal :price, precision: 8, scale: 2, null: false, default: 0
      t.integer :stock, null: false, default: 0

      t.timestamps
    end

    add_index :books, :title
  end
end
