class CreateActions < ActiveRecord::Migration[8.0]
  def change
    create_table :actions do |t|
      t.integer :type
      t.integer :obj_id
      t.integer :sub_id

      t.timestamps
    end
  end
end
