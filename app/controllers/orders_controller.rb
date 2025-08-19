class OrdersController < ApplicationController
  before_action :check_order, only: [:new]

  def new
    if !current_or_guest_user.cart.cartitems.present?
      redirect_to root_path
    end
    if @existing_order.present? 
      redirect_to edit_orders_path(current_or_guest_user.id, @existing_order.id)
    end
    @order = params[:order] ? Order.new(params[:order].permit!) : Order.new
    order_processing
  end

  def create
    @order = current_or_guest_user.orders.new(order_params)
    @order_items = []
    if @order.valid?
      # @order.save
      current_or_guest_user.cart.cartitems.each do |item|
        puts item
        @order_items.push(@order.lineitems.new(price: item.product.price, quantity: item.quantity, product_id: item.product.id))
      end
      session[:order_items] = @order_items
      session[:order] = @order
      redirect_to confirmation_orders_path
    else
      redirect_to new_user_order_path(order: params[:order].permit!)
    end
  end

  def index
  end

  def edit
    @order = params[:order_params] ? Order.new(params[:order_params].permit!) : Order.new(session[:order])
    order_processing
  end

  def update
    @order = current_or_guest_user.orders.new(order_params)
    if @order.valid?
      session[:order] = @order
      redirect_to confirmation_orders_path(@order)
    else
      redirect_to edit_orders_path(order_params: order_params)
    end
  end

  def confirmation
    @order = session[:order]
    @order_items = session[:order_items]
  end

  def confirm
    @order = Order.create(session[:order])
    session[:order_items].each do |item|
      @order.lineitems.create(item)
    end
    @cart = Cart.find_by(user_id: current_or_guest_user.id)
    @cart_items = @cart.cartitems
    @cart_items.destroy_all
    @u_user = User.find_by(email: @order.email)
    if @u_user.present?
      @order.update_attribute(:user_id, @u_user.email)
    else
      @u = User.create(email: @order.email, guest: true)
      @u.save!(:validate => false)
    end
    User.find_by(id: current_or_guest_user.id).destroy
    cookies.delete :guest_user_email
    flash[:order_success] = "Order Placed Successfully"
    redirect_to root_path
  end

  protected

  def order_processing
    @order.validate
    @total_price = 0.0
    @cart_products = Cart.find_by(user_id: current_or_guest_user.id)
    @cart_products.cartitems.each do |item|
      item_price = item.product.price
      product_price = 0
      if item.quantity > 1
        for val in 1..item.quantity
          product_price = product_price + item_price
        end
        @total_price = @total_price + product_price
      else
        @total_price = @total_price + item_price
      end
    end
  end

  def order_params
    params.require(:order).permit(:full_name, :email, :address, :city, :country_name, :state, :zip_code, :phone_number, :total_price)
  end

  def set_order
    @order = current_or_guest_user.orders.find(params[:id])
  end

  def check_order
    @existing_order = current_or_guest_user.orders.where(confirmation: false).first
  end
end
