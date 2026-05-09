class CreateUncannyValleyBodies < ActiveRecord::Migration[8.0]
  def change
    create_table :uncanny_valley_bodies do |t|
      t.text :corps_simule
      t.text :rate
      t.text :revendication

      t.timestamps
    end
  end
end
