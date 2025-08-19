class CreateCartModalAndCartItems < ActiveRecord::Migration[5.2]
  def change
    create_table :carts do |t|
      t.integer :user_id
      t.timestamps
    end
    create_table :cartitems do |t|
      t.integer :cart_id
      t.integer :product_id
      t.integer :quantity, :default => 1
      t.timestamps
    end
  end
end
