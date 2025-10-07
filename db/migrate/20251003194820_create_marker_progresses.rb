class CreateMarkerProgresses < ActiveRecord::Migration[8.0]
  def change
    create_table :marker_progresses do |t|
      t.references :user, null: false, foreign_key: true
      t.string :marker_id, null: false
      t.string :marker_type, null: false

      t.timestamps
    end

    add_index :marker_progresses, [:user_id, :marker_id, :marker_type], unique: true
  end
end
