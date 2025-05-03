class RenameTypeAttributeInAction < ActiveRecord::Migration[8.0]
  def change
    rename_column :actions, :type, :action_type
  end
end
