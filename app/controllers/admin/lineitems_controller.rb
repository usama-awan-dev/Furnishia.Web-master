class Admin::LineitemsController < AdminController
  def index
    if params[:company_id].present?
     @company = Company.find(params[:company_id])
     sql = "Select *,od.email as customer_email, co.title as company_name ,pt.title as product_title from Orders od INNER JOIN LineItems li  ON od.id = li.order_id INNER JOIN Products pt ON li.product_id = pt.id INNER JOIN Companies co On pt.company_id = co.id where co.user_id = #{@company.user_id}"
     @companies_orders = ActiveRecord::Base.connection.execute(sql)
    else
      @lineitems = Lineitem.all
    end
  end 
end