

tas = Airport.find_or_create_by!(code: "TAS")
rix = Airport.find_or_create_by!(code: "RIX")
waw = Airport.find_or_create_by!(code: "WAW")
krk = Airport.find_or_create_by!(code: "KRK")

airports = [tas, rix, waw, krk]


15.times do
  departure = airports.sample
  arrival = (airports - [departure]).sample


  Flight.create!(
    start_time: rand(1..30).days.from_now,
    duration: rand(60..600),
    departure_airport: departure,
    arrival_airport: arrival
  )
end

