ENV["RAILS_ENV"] ||= "test"
require_relative "../config/environment"
require "rails/test_help"

module ActiveSupport
  class TestCase
    # Run tests in parallel with specified workers
    parallelize(workers: :number_of_processors)

    # Setup all fixtures in test/fixtures/*.yml for all tests in alphabetical order.
    fixtures :all

    # Add more helper methods to be used by all tests here...
  end
end

class ActionDispatch::IntegrationTest
  def sign_in_as_employer(employer, password: "password123")
    post auth_employer_session_path, params: { email: employer.email, password: password }
  end

  def sign_in_as_candidate(candidate, password: "password123")
    post auth_candidate_session_path, params: { email: candidate.email, password: password }
  end
end
