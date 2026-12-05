class CreateVoters < ActiveRecord::Migration[4.2]
  def change
    create_table :voters do |t|
      t.string :username
      t.string :password

      t.timestamps null: false
    end
  end
end
