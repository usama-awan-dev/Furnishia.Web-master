class AddInterviewToProfiles < ActiveRecord::Migration[5.2]
  def change
    add_column :profiles, :interview, :string
  end
end
