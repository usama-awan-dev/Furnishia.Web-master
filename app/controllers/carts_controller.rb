class CartsController < ApplicationController
  before_action :set_cart, only: [:show, :remove_product]
  def show
    @cart_products = @cart.cartitems
  end
  
  def remove_product
    @product = @cart.cartitems.find(params[:item_id]).destroy
  end

  def update_quantity
    @item = current_or_guest_user.cart.cartitems.find(params[:id].split("_")[2])
    if @item.update_attribute(:quantity, params[:quantity])
      "Updated successfully"
    else
      "Error While Updating"
    end
  end

  protected

  def set_cart
    @cart = Cart.find(params[:cart_id] ? params[:cart_id] : params[:id])
  end
  
end
