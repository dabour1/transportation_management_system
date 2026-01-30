class Api::V1::TrucksController < ApplicationController
  before_action :authenticate_driver

  def index
    @pagy, @trucks = fetch_trucks
    render json: response_data(@trucks, @pagy)
  end

  def create
    truck = Truck.new(truck_params)
    if truck.save
      render json: { message: "Truck created successfully" }, status: :created
    else
      render json: { errors: truck.errors.full_messages }, status: :unprocessable_entity
    end
  end

  private

  def fetch_trucks
    pagy(Truck.select(:id, :name, :truck_type), limit: 5)
  end

  def response_data(trucks, pagy)
    {
      trucks: trucks,
      meta: pagination_metadata(pagy),
    }
  end

  def truck_params
    params.permit(:name, :truck_type)
  end
end
