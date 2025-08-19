class ProductCategoryController < ApplicationController

  def show
    @product_category = ProductCategory.friendly.find(params[:id])
    @product_category.punch(request)
    @products = Product.where(product_category_id: @product_category.id).paginate(page: params[:page], per_page: 21)
  end
end
