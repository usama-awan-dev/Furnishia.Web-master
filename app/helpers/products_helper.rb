module ProductsHelper
  def like_count(product, start_date, end_data)
    product.likes.where('created_at BETWEEN ? AND ?', start_date, end_data).count
  end
  def comment_count(product, start_date, end_data)
    product.comments.where('created_at BETWEEN ? AND ?', start_date, end_data).count
  end
  def check_availability(product)
    if product.availability == '0'
      'Not available'
    elsif product.availability == '1'
      'Available'
    elsif product.availability == '2'
      'Available On Order'
    end

  end
end
