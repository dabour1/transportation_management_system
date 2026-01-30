class ApplicationController < ActionController::API
  include Pagy::Backend

  def authenticate_driver
    token = extract_token_from_request
    decoded_token = decode_token(token)
    @current_driver = find_driver_from_token(decoded_token)

    render_unauthorized unless @current_driver
  end

  def pagination_metadata(pagy)
    {
      current_page: pagy.page,
      total_pages: pagy.pages,
      total_count: pagy.count,
    }
  end

  private

  # Extracts the token from the Authorization header in the request
  def extract_token_from_request
    request.headers["Authorization"]&.split(" ")&.last
  end

  # Decodes the JWT token using the secret key base
  def decode_token(token)
    JWT.decode(token, Rails.application.credentials.secret_key_base, true, { algorithm: "HS256" }) rescue nil
  end

  # Finds the driver associated with the decoded JWT token
  def find_driver_from_token(decoded_token)
    return nil if decoded_token.nil?
    Driver.find_by(id: decoded_token.first&.dig("driver_id"))
  end

  # Renders an unauthorized error if the driver is not found
  def render_unauthorized
    render json: { error: "Unauthorized" }, status: :unauthorized
  end
end
