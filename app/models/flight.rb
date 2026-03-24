class Flight < ApplicationRecord
  belongs_to :departure_airport, class_name: "Airport"
  belongs_to :arrival_airport, class_name: "Airport"

  def self.search(departure, arrival, date)
    includes(:departure_airport, :arrival_airport)
      .where(
        departure_airport_id: departure,
        arrival_airport_id: arrival,
        start_datetime: date.to_date.all_day
      )
  end
end
