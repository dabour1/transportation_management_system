class Api::V1::TruckAssignmentsController < ApplicationController
  before_action :authenticate_driver

  def create
    truck = find_truck(params[:truck_id])
    return if truck.nil?

    if @current_driver.truck_assignments.exists?(truck: truck)
      render json: { error: "Truck already assigned to this driver" }, status: :conflict
    else
      assign_new_truck(truck)
    end
  end

  def index
    @pagy, @assignments = pagy(fetch_driver_assignments, items: 5)
    render json: @assignments, each_serializer: TruckAssignmentSerializer, meta: pagination_metadata(@pagy)
  end

  private

  # Fetches the truck assignments for the current driver with associated trucks
  def fetch_driver_assignments
    #. "No worries about the N+1 query problem, as joins(:truck) prevents it in this case and we get just the necessary data...
    @current_driver.truck_assignments
      .joins(:truck)
      .select("truck_assignments.*, trucks.name, trucks.truck_type")
  end

  # Formats the assignments into a desired structure
  def format_assignments(assignments)
    assignments.map do |assignment|
      {
        truck_name: assignment.truck.name,
        truck_type: assignment.truck.truck_type,
        assignment_date: assignment.assignment_date,
      }
    end
  end

  # Finds a truck by its ID, returns nil if not found
  def find_truck(truck_id)
    truck = Truck.find_by(id: truck_id)
    if truck.nil?
      render json: { error: "Truck not found" }, status: :not_found
    end
    truck
  end

  # Assigns a truck to the current driver if it's not already assigned
  def assign_new_truck(truck)
    TruckAssignment.create!(
      driver: @current_driver,
      truck: truck,
      assignment_date: Date.today,
    )

    render json: { message: "Truck assigned successfully" }, status: :created
  end
end
