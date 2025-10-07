class User < ApplicationRecord
    has_secure_password

    has_many :marker_progresses, dependent: :destroy
    
    validates :email, presence: true, uniqueness: true
end
