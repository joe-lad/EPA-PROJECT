require "application_system_test_case"

class LeadsTest < ApplicationSystemTestCase
  setup do
    @lead = leads(:one)
  end

  test "visiting the index" do
    visit leads_url
    assert_selector "h1", text: "Leads"
  end

  test "should create lead" do
    visit leads_url
    click_on "New lead"

    fill_in "Address", with: @lead.Address
    fill_in "Companyname", with: @lead.CompanyName
    check "Contactconsent" if @lead.ContactConsent
    fill_in "Employeecount", with: @lead.EmployeeCount
    fill_in "Firstname", with: @lead.FirstName
    fill_in "Lastname", with: @lead.LastName
    check "Newsletterconsent" if @lead.NewsLetterConsent
    fill_in "Position", with: @lead.Position
    fill_in "Telephone", with: @lead.Telephone
    fill_in "Email", with: @lead.email
    fill_in "Questions", with: @lead.questions
    click_on "Create Lead"

    assert_text "Lead was successfully created"
    click_on "Back"
  end

  test "should update Lead" do
    visit lead_url(@lead)
    click_on "Edit this lead", match: :first

    fill_in "Address", with: @lead.Address
    fill_in "Companyname", with: @lead.CompanyName
    check "Contactconsent" if @lead.ContactConsent
    fill_in "Employeecount", with: @lead.EmployeeCount
    fill_in "Firstname", with: @lead.FirstName
    fill_in "Lastname", with: @lead.LastName
    check "Newsletterconsent" if @lead.NewsLetterConsent
    fill_in "Position", with: @lead.Position
    fill_in "Telephone", with: @lead.Telephone
    fill_in "Email", with: @lead.email
    fill_in "Questions", with: @lead.questions
    click_on "Update Lead"

    assert_text "Lead was successfully updated"
    click_on "Back"
  end

  test "should destroy Lead" do
    visit lead_url(@lead)
    click_on "Destroy this lead", match: :first

    assert_text "Lead was successfully destroyed"
  end
end
