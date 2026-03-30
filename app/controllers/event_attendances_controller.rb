class EventAttendancesController < ApplicationController
  def new
    @event_attendance = EventAttendance.new
  end

  def create
    @event_attendance = current_user.attendances.build(event_attendance_params)

    if @event_attendance.save
      redirect_to events_path
    else
      render :new, status: :unprocessable_entity
    end
  end

  private
  def event_attendance_params
    params.expect(event_attendance: [ :attended_event_id ])
  end
end
