class ApplicationController < ActionController::Base
  before_action :configure_permitted_parameters, if: :devise_controller?
  before_action :get_data

  def get_data
    @product_categories = ProductCategory.all
    @categories = Category.all
  end
  protected

  def configure_permitted_parameters
    params[:user][:role] = params[:user][:role].to_i if params[:user].present?
    devise_parameter_sanitizer.permit(:sign_up, keys: [:role, :first_name,:last_name, :username, :contact_details, :category_id, :city_id, :country_id])
  end
  # before_action :authenticate_user!
  def after_sign_up_path_for(resource)
    if resource.is_admin?
      admin_users_path
    elsif resource.is_vendor?
      admin_profile_path resource.profile
    elsif resource.is_customer?
      root_path
    end
  end

  def after_sign_in_path_for(resource)
    if resource.is_admin?
      admin_users_path
    elsif resource.is_vendor?
      # admin_profile_path resource.profile
      admin_dashboards_path
    elsif resource.is_customer?
      root_path
    end
  end

  def after_sign_out_path_for(resource)
    root_path
  end

  def current_or_guest_user
    if current_user
      if cookies.signed[:guest_user_email]
        logging_in
        guest_user.delete
        cookies.delete :guest_user_email
      end
      current_user
    else
      guest_user
    end
  end

  def guest_user
    @cached_guest_user ||=
      User.find_by!(email: (cookies.permanent.signed[:guest_user_email] ||= create_guest_user.email))
  rescue ActiveRecord::RecordNotFound #
    cookies.delete :guest_user_email
    guest_user
  end

  private

  def logging_in
    # put all your processing for transferring
    # from a guest user to a registered user
    # i.e. update votes, update comments, etc.
  end

  def create_guest_user
    u = User.create(:email => "guest_#{Time.now.to_i}#{rand(99)}@example.com", :guest => true, role: 'customer')
    # u.skip_confirmation!
    u.save!(:validate => false)
    u
  end
end
