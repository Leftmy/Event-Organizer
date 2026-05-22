require 'json'
require 'yaml'

# CREATE
def add_event(collection, new_data)
    new_id = collection.keys.max.to_i + 1
    collection[new_id] = new_data
    new_id
end

# RETRIEVE
def list_events(collection)
    if collection.empty?
        "Collection is empty"
    end
    collection.each do | id, event |
        puts "ID: #{id}"
        puts "Title: #{event[:title]}"
        puts "Category: #{event[:category]}"
        puts "Status: #{event[:status]}"
        puts "Dates: #{event[:start_date]} - #{event[:end_date]}"
        puts "Price: #{event[:price]}"
        puts "Participants: #{event[:participants].join(', ')}"
        puts "Locations: #{event[:locations].join(', ')}"
        puts "-" * 40
    end
    puts "\n"
end
# UPDATE
def edit_event(collection, id, new_data)
    if !collection.key?(id)
        puts "Event with id=#{id} not found"
        return
    end
    collection[id] = new_data
end
# DELETE
def delete_event(collection, id)
    if !collection.key?(id)
        puts "Event with id=#{id} not found"
        return
    end
    collection.delete(id)
end
# FIND BY TITLE
def find_by_title(collection, title)
    collection.select do |_id, event|
        event[:title].downcase.include?(title.downcase)
    end
end
# FILTER BY CATEGORY
def filter_by_category(collection, category)
    collection.select { |_id, e| e[:category] == category }
end
# FILTER BY STATUS
def filter_by_status(collection, status)
    collection.select { |_id, e| e[:status] == status }
end
# JSON
# Save
def save_to_json(collection, filename)
    File.write(filename, JSON.pretty_generate(collection))
end
# Load
def load_from_json(filename)
    data = JSON.parse(File.read(filename), symbolize_names: true)
    # Additional transforming for main keys, because JSON stores it only in string format
    data.transform_keys { |k| k.to_s.to_i }
rescue Errno::ENOENT
    puts "File not found: #{filename}"
    {}
end
# YAML
# Save
def save_to_yaml(collection, filename)
    File.write(filename, collection.to_yaml)
end
# Load
def load_from_yaml(filename)
    YAML.load_file(filename)
rescue Errno::ENOENT
    puts "File not found: #{filename}"
    {}
end
            