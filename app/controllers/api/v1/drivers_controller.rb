class Api::V1::DriversController < ApplicationController
  require "jwt"

  SECRET_KEY = Rails.application.credentials.secret_key_base

  def create
    driver = Driver.new(driver_params)
    if driver.save
      render json: { message: "Driver created successfully" }, status: :created
    else
      render json: { errors: driver.errors.full_messages }, status: :unprocessable_entity
    end
  end

  def login
    driver = Driver.find_by(email: params[:email])
    if driver&.authenticate(params[:password])
      token = JWT.encode({ driver_id: driver.id }, SECRET_KEY, "HS256")
      render json: { token: token }, status: :ok
    else
      render json: { error: "Invalid email or password" }, status: :unauthorized
    end
  end

  private

  def driver_params
    params.permit(:email, :password, :name, :password, :license_number, :city)
  end
end
