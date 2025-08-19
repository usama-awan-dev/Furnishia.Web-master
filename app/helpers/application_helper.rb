module ApplicationHelper
  def with_new_lines(string)
    (h(string).gsub(/\n/, '<br/>')).html_safe
  end
  def user_cart?
    @cart = Cart.find_by(user_id: current_or_guest_user.id)
    if @cart.present? && @cart.products.exists?
      return true
    else
      return false
    end
  end

  def get_product(id)
    Product.find(id)
  end

  def calculate_price(price, quantity)
    total_price = 0.0
    for val in 1..quantity
      total_price = total_price + price
    end
    return total_price
  end
end
