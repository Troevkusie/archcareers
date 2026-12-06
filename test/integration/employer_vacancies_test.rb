require "test_helper"

class EmployerVacanciesTest < ActionDispatch::IntegrationTest
  test "работодатель без названия попадает на «Представьтесь»" do
    sign_in_as_employer(employers(:nameless))
    get employer_dashboard_path
    assert_redirected_to edit_employer_profile_path
  end

  test "пустое название не сохраняется" do
    sign_in_as_employer(employers(:nameless))
    patch employer_profile_path, params: { employer: { name: "  " } }
    assert_response :unprocessable_content
  end

  test "кандидат не попадает в кабинет работодателя" do
    sign_in_as_candidate(candidates(:one))
    get employer_dashboard_path
    assert_response :redirect
  end
end
