class CreateLineitems < ActiveRecord::Migration[5.2]
  def change
    create_table :lineitems do |t|
      t.integer :order_id
      t.integer :product_id
      t.integer :quantity, :default => 1
      t.decimal :price, precision: 10, scale: 2
      t.boolean :order_confirmation
      
      t.timestamps
    end
  end
end
