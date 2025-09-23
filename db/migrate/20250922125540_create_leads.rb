class CreateLeads < ActiveRecord::Migration[8.0]
  def change
    create_table :leads do |t|
      t.string :FirstName
      t.string :LastName
      t.string :CompanyName
      t.string :Address
      t.integer :EmployeeCount
      t.string :Position
      t.string :Telephone
      t.string :Email
      t.boolean :ContactConsent
      t.boolean :NewsLetterConsent
      t.text :Questions

      t.timestamps
    end
  end
end
