class Lead < ApplicationRecord
    validates_presence_of :FirstName, :LastName, :CompanyName, :Address, :EmployeeCount, :Position, :Telephone, :Email

    enum :EmployeeCount, {
        "1-50": 0,
        "51-100": 1,
        "100+": 2,
        "500+": 3
    }
end
