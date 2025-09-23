require "test_helper"

class LeadsControllerTest < ActionDispatch::IntegrationTest
  setup do
    @lead = leads(:one)
    @user = users(:one)
  end

  test "should get index" do
    log_in @user
    get leads_url
    assert_response :success
  end

  test "should get new" do
    log_in @user
    get new_lead_url
    assert_response :success
  end

  test "should create lead" do
    log_in @user
    assert_difference("Lead.count") do
      post leads_url, params: { lead: { Address: @lead.Address, CompanyName: @lead.CompanyName, ContactConsent: @lead.ContactConsent, EmployeeCount: @lead.EmployeeCount, FirstName: @lead.FirstName, LastName: @lead.LastName, NewsLetterConsent: @lead.NewsLetterConsent, Position: @lead.Position, Telephone: @lead.Telephone, Email: @lead.Email, Questions: @lead.Questions } }
    end

    assert_redirected_to root_path(thanks: true)
  end

  test "should show lead" do
    log_in @user
    get lead_url(@lead)
    assert_response :success
  end

  test "should get edit" do
    log_in @user
    get edit_lead_url(@lead)
    assert_response :success
  end

  test "should update lead" do
    log_in @user
    patch lead_url(@lead), params: { lead: { Address: @lead.Address, CompanyName: @lead.CompanyName, ContactConsent: @lead.ContactConsent, EmployeeCount: @lead.EmployeeCount, FirstName: @lead.FirstName, LastName: @lead.LastName, NewsLetterConsent: @lead.NewsLetterConsent, Position: @lead.Position, Telephone: @lead.Telephone, Email: @lead.Email, Questions: @lead.Questions } }
    assert_redirected_to lead_url(@lead)
  end

  test "should destroy lead" do
    log_in @user
    assert_difference("Lead.count", -1) do
      delete lead_url(@lead)
    end

    assert_redirected_to leads_url
  end

  test "shouldn't get index when logged out" do
    get leads_url
    assert_redirected_to new_user_session_path()
  end

  test "should get new when logged out" do
    get new_lead_url
    assert_response :success
  end

  test "should create lead when logged out" do
    assert_difference("Lead.count") do
      post leads_url, params: { lead: { Address: @lead.Address, CompanyName: @lead.CompanyName, ContactConsent: @lead.ContactConsent, EmployeeCount: @lead.EmployeeCount, FirstName: @lead.FirstName, LastName: @lead.LastName, NewsLetterConsent: @lead.NewsLetterConsent, Position: @lead.Position, Telephone: @lead.Telephone, Email: @lead.Email, Questions: @lead.Questions } }
    end

    assert_redirected_to root_path(thanks: true)
  end

  test "shouldn't show lead when logged out" do
    get lead_url(@lead)
    assert_redirected_to new_user_session_path()
  end

  test "shouldn't get edit when logged out" do
    get edit_lead_url(@lead)
    assert_redirected_to new_user_session_path()
  end

  test "shouldn't update lead when logged out" do
    patch lead_url(@lead), params: { lead: { Address: @lead.Address, CompanyName: @lead.CompanyName, ContactConsent: @lead.ContactConsent, EmployeeCount: @lead.EmployeeCount, FirstName: @lead.FirstName, LastName: @lead.LastName, NewsLetterConsent: @lead.NewsLetterConsent, Position: @lead.Position, Telephone: @lead.Telephone, Email: @lead.Email, Questions: @lead.Questions } }
    assert_redirected_to new_user_session_path()
  end

  test "shouldn't destroy lead when logged out" do
    assert_difference("Lead.count", 0) do
      delete lead_url(@lead)
    end

    assert_redirected_to new_user_session_path()
  end

  # validates presence of things
  # validates email
  # validates phone
  # consent checkboxes work x2
end
