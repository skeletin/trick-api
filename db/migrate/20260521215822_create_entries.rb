class CreateEntries < ActiveRecord::Migration[8.1]
  def change
    create_table :entries do |t|
      t.string :name, null: false
      t.string :instagram_handle, null: false
      t.string :spoil_level, null: false

      t.timestamps
    end

    add_index :entries, :created_at
  end
end
