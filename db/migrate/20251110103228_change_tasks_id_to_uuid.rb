

class ChangeTasksIdToUuid < ActiveRecord::Migration[7.2]
  # We must define a temporary model inside the migration
  # so it works with the old table structure.
  class OldTask < ApplicationRecord
    self.table_name = :tasks_old
  end

  def up
    # 1. RENAME the original 'tasks' table
    rename_table :tasks, :tasks_old

    # 2. CREATE the new 'tasks' table with the correct UUID ID
    create_table :tasks, id: :uuid do |t|
      t.string :title
      t.text :description
      t.boolean :is_completed, default: false, null: false
      t.timestamps
    end

    # 3. Tell the Task model to refresh its understanding of the columns
    Task.reset_column_information

    # 4. COPY the data from the old table to the new one
    OldTask.all.each do |old_task|
      # Create a new Task record
      Task.create!(
        title: old_task.title,
        description: old_task.description,
        is_completed: old_task.is_completed,
        created_at: old_task.created_at,
        updated_at: old_task.updated_at
      )
      # The new UUID `id` will be generated automatically by Rails
    end

    # 5. DROP the old table
    drop_table :tasks_old
  end

  def down
    # This migration is very hard to reverse.
    # We would have to do the *entire* process in reverse.
    # For this lesson, we will say it's irreversible.
    raise ActiveRecord::IrreversibleMigration
  end
end
