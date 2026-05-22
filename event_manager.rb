require 'json'
require 'yaml'
require_relative 'event'

class EventManager
  attr_reader :collection

  def initialize
    @collection = {}
  end

  # CREATE
  def add_event(event)
    new_id = @collection.keys.max.to_i + 1
    @collection[new_id] = event
    new_id
  end

  # RETRIEVE
  def list_events
    if @collection.empty?
      puts "Collection is empty"
      return
    end

    @collection.each do |id, event|
      puts "ID: #{id}"
      puts "Title: #{event.title}"
      puts "Category: #{event.category}"
      puts "Status: #{event.status}"
      puts "Dates: #{event.start_date} - #{event.end_date}"
      puts "Price: #{event.price}"
      puts "Participants: #{event.participants.join(', ')}"
      puts "Locations: #{event.locations.join(', ')}"
      puts "-" * 40
    end
    puts "\n"
  end

  # UPDATE
  def edit_event(id, new_event)
    if !@collection.key?(id)
      puts "Event with id=#{id} not found"
      return false
    end
    @collection[id] = new_event
    true
  end

  # DELETE
  def delete_event(id)
    if !@collection.key?(id)
      puts "Event with id=#{id} not found"
      return false
    end
    @collection.delete(id)
    true
  end

  # FIND BY TITLE
  def find_by_title(title)
    @collection.select do |_id, event|
      event.title.downcase.include?(title.downcase)
    end
  end

  # FILTER BY CATEGORY
  def filter_by_category(category)
    @collection.select { |_id, event| event.category == category }
  end

  # FILTER BY STATUS
  def filter_by_status(status)
    @collection.select { |_id, event| event.status == status }
  end

  # JSON 
  def save_to_json(filename)
    hash_collection = @collection.transform_values { |event| event.to_h }
    File.write(filename, JSON.pretty_generate(hash_collection))
  end

  def load_from_json(filename)
    data = JSON.parse(File.read(filename), symbolize_names: true)
    
    @collection = {}
    data.each do |id, event_hash|
      @collection[id.to_s.to_i] = Event.from_h(event_hash)
    end
    true
  rescue Errno::ENOENT
    false
  end

  # YAML 
  def save_to_yaml(filename)
    File.write(filename, @collection.to_yaml)
  end

  def load_from_yaml(filename)
    loaded_data = YAML.load_file(filename, permitted_classes: [Event, Symbol])
    @collection = loaded_data.is_a?(Hash) ? loaded_data : {}
    true
  rescue Errno::ENOENT
    false
  end
end