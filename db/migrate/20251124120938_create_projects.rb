class CreateProjects < ActiveRecord::Migration[8.1]
  def change
    create_table :projects do |t|
      t.string :name
      t.text :description
      t.string :status
      t.string :priority
      t.date :start_date
      t.date :due_date
      t.decimal :budget
      t.datetime :scheduled_at
      t.boolean :is_active
      t.string :category
      t.text :tags

      t.timestamps
    end
  end
end
