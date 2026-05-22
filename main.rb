require_relative 'event'

FILE_JSON = "lab1/events.json"
FILE_YAML = "lab1/events.yaml"

# Mock data
def seed_events
  [
    {
      title: "Ruby конференція",
      participants: ["Іван Петренко", "Марія Коваль"],
      locations: ["Київ", "Онлайн"],
      category: "Конференція",
      start_date: "2024-03-01",
      end_date: "2024-03-03",
      price: 500.0,
      status: "planned"
    },
    {
      title: "Хакатон з AI",
      participants: ["Олег Сидоренко"],
      locations: ["Львів"],
      category: "Хакатон",
      start_date: "2024-04-15",
      end_date: "2024-04-17",
      price: 0.0,
      status: "planned"
    },
    {
      title: "Python конференція",
      participants: ["Тарас Бульба"],
      locations: ["Черкаси"],
      category: "Конференція",
      start_date: "2026-05-01",
      end_date: "2026-05-02",
      price: 10.0,
      status: "cancelled"
    }
  ]
end

# saving into files
def save_collection(type, collection)
    if type == "JSON"
        save_to_json(collection, FILE_JSON)
    elsif type == "YAML"
        save_to_yaml(collection, FILE_YAML)
    else
        puts "Unknown file type"
    end
end

# loading from files
def load_collection(type)
    type = type.upcase
    if type == "JSON"
        load_from_json(FILE_JSON)
    elsif type == "YAML"
        load_from_yaml(FILE_YAML)
    else
        puts "Wrong input!"
        {}
    end
end

puts "Please choose type of file (JSON/YAML): "
file_type = gets.chomp.strip.upcase

collection = load_collection(file_type)

seed_events.each do |event|
  add_event(collection, event)
end

# Search by title
list_events(
  find_by_title(collection, "Python конференція")
)

# Filter by category, status
list_events(
  filter_by_category(collection, "Конференція")
)

list_events(
  filter_by_status(collection, "cancelled")
)

# Edit
edit_event(collection, 2, seed_events[2])

# Delete
delete_event(collection, 3)

# Save
save_collection(file_type, collection)