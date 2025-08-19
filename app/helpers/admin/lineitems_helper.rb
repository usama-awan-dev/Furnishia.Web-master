module Admin::LineitemsHelper
  def lineitem_form_attributes lineitem
    if Lineitem.exists? order.id
      return { url: admin_lineitem_path(order), method: :put }
    else
      return { url: admin_lineitems_path, method: :post }
    end
  end
end