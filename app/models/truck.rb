class Truck < ApplicationRecord
    has_many :truck_assignments
    has_many :drivers, through: :truck_assignments
  
    validates :name, presence: { message: "Name can't be blank" }
    validates :truck_type, presence: { message: "Truck type can't be blank" }
end
