class CreateOrders < ActiveRecord::Migration[5.2]
  def change
    create_table :orders do |t|
      t.integer :user_id
      t.integer :vendor_id
      t.string :full_name
      t.string :email
      t.string :state
      t.string :address
      t.string :apartment
      t.string :city
      t.string :country_name
      t.string :postal_code
      t.string :phone_number
      t.decimal :sub_total, precision: 10, scale: 2
      t.decimal :total_price, precision: 10, scale: 2
      t.boolean :confirmation, :default => false

      t.timestamps
    end
  end
end
