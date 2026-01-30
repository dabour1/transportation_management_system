class TruckAssignmentSerializer < ActiveModel::Serializer
  attributes :assignment_date,
             :truck_name, :truck_type

  def truck_name
    object.truck.name
  end

  def truck_type
    object.truck.truck_type
  end
end
