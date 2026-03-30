class Event < ApplicationRecord
  belongs_to :creator, class_name: "User"
  has_many :attendees, foreign_key: "attended_event_id", class_name: "EventAttendance"

  scope :previous, -> { where(date: ..(Time.now.midnight)) }
  scope :upcoming, -> { where(date: (Time.now.midnight)..) }

  # def self.previous
  #   Event.where(date: ..(Time.now.midnight))
  # end

  # def self.upcoming
  #   Event.where(date: (Time.now.midnight)..)
  # end
end
