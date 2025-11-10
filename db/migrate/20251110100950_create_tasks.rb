class CreateTasks < ActiveRecord::Migration[7.2]
  def change
    # Add id: :uuid here
    create_table :tasks, id: :uuid do |t|
      t.string :title
      t.text :description
      t.boolean :is_completed, default: false, null: false

      t.timestamps
    end
  end
end
