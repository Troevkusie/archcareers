class Employer::BaseController < ApplicationController
  before_action :authenticate_employer!
  before_action :require_employer_name!

  private

  def require_employer_name!
    redirect_to edit_employer_profile_path if Current.employer.name.blank?
  end
end
