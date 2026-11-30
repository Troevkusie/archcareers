class Employer::ProfilesController < Employer::BaseController
  skip_before_action :require_employer_name!

  def edit
    @employer = Current.employer
  end

  def update
    @employer = Current.employer
    if @employer.update(profile_params)
      redirect_to employer_dashboard_path, notice: "Данные компании сохранены"
    else
      render :edit, status: :unprocessable_content
    end
  end

  private

  def profile_params
    params.expect(employer: [ :name ])
  end
end
