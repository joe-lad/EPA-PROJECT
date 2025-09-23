json.extract! lead, :id, :FirstName, :LastName, :CompanyName, :Address, :EmployeeCount, :Position, :Telephone, :email, :ContactConsent, :NewsLetterConsent, :questions, :created_at, :updated_at
json.url lead_url(lead, format: :json)
