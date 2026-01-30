class Driver < ApplicationRecord

    has_secure_password

    has_many :truck_assignments
    has_many :trucks, through: :truck_assignments
  
    validates :email, presence: { message: "Email cannot be blank" },
    uniqueness: { message: "Email has already been taken" },
    format: { with: URI::MailTo::EMAIL_REGEXP, message: "Email format is invalid" }

    validates :password, presence: { message: "Password cannot be blank" },
        length: { minimum: 6, message: "Password must be at least 6 characters long" }

    validates :name, presence: { message: "Name cannot be blank" },
    length: { maximum: 50, message: "Name cannot be longer than 50 characters" }

    validates :license_number ,
                uniqueness: { message: "License number has already been taken" }

    validates :city,  
        length: { maximum: 100, message: "City cannot be longer than 100 characters" }
        
    validates :password, format: { 
        with: /\A(?=.*[a-z])(?=.*[A-Z])(?=.*\d)(?=.*[@$!%*?&])[A-Za-z\d@$!%*?&]{8,}\z/,
        message: "must contain at least one lowercase letter, one uppercase letter, one digit, one special character, and be at least 8 characters long"
        }
          
             

end
  