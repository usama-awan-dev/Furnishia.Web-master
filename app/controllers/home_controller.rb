class HomeController < ApplicationController
  def index
    current_or_guest_user.present?
    @categories = Category.all
    @blogs = Blog.all.order("created_at DESC").limit(8)
    @popular_products = Product.most_hit(nil, 8)
    @popular_vendors = User.product_vendors.most_hit(nil,8)
    @advertisements = Advertisement.all.order("created_at DESC").limit(8)
    @aaa = User.all.where(AAA:true).limit(50)
    category = Category.find_by(title: 'Architects')
    if category.nil?
      @popular_architects = []
    else
      @popular_architects = User.most_hit(nil ,8).vendor.where(category_id: category.id)
    end
    category = Category.find_by(title: 'Interior Designer')
    if category.nil?
      @popular_interior_designers = []
    else
      @popular_interior_designers = User.most_hit(nil ,8).vendor.where(category_id: category.id)
    end
    category = Category.find_by(title: 'Product Designer')
    if category.nil?
      @popular_product_designers = []
    else
      @popular_product_designers = User.most_hit(nil ,8).vendor.where(category_id: category.id)
    end
    @cities = City.all.order("created_at DESC")
  end

  def search
    respond_to do |format|
      format.js {
        if params.has_key?(:user_id)
          @user = User.find(params[:user_id])
          @products = @user.products.search_filter(params[:product_category_id])
        else
          @products = Product.search_filter(params[:product_category_id])
        end
      }
      format.html {
        @categories = Category.all 
        if params[:q].blank? and params[:location].blank?
          @products = Product.all.paginate(page: params[:page], per_page: 20)
        elsif Product.search(params[:q], params[:location]).present?
           @products = Product.search(params[:q], params[:location]).paginate(page: params[:page], per_page: 20)
        else  
          if Company.where('lower(title) LIKE ?', "%#{params[:q].downcase}%").present?
            companies = Company.where('lower(title) LIKE ?', "%#{params[:q].downcase}%") 
            if companies && Product.where(company_id: companies.pluck(:id)).present?
              @products = Product.where(company_id: companies.pluck(:id)).paginate(page: params[:page], per_page: 20)
            else
             @products = Product.all.paginate(page: params[:page], per_page: 20)
           end 
          else
           @products = Product.all.paginate(page: params[:page], per_page: 20)
          end
          
        end
        # @products = User.where(city_id:(params[:city_id])).collect(&:@products).flatten
        @product_categories = ProductCategory.all
        
        # @product_types = ProductType.all
      }
    end
  end
end
