class Order < ApplicationRecord
  has_many :lineitems, dependent: :destroy
  has_many :products, through: :lineitems

  validates_presence_of :full_name, message: "can't be blank"
  validates_presence_of :email, message: "can't be blank"
  validates_presence_of :phone_number, message: "can't be blank"
  validates_presence_of :address, message: "can't be blank"
  validates_presence_of :city, message: "can't be blank"
  validates_presence_of :state, message: "can't be blank"
  validates_presence_of :country_name, message: "can't be blank"
end
