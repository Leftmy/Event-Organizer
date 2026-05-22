require_relative 'event_manager'

JSON_FILE = "lab2/events.json"
YAML_FILE = "lab2/events.yaml"

manager = EventManager.new

def safe_gets
  gets.encode('UTF-8', invalid: :replace, undef: :replace).chomp
end

def input_event
  print "Title: "
  title = safe_gets

  print "Participants (comma separated): "
  participants = safe_gets.split(',').map(&:strip).reject(&:empty?)

  print "Locations (comma separated): "
  locations = safe_gets.split(',').map(&:strip).reject(&:empty?)

  print "Category: "
  category = safe_gets

  print "Start date (YYYY-MM-DD): "
  start_date = safe_gets

  print "End date (YYYY-MM-DD): "
  end_date = safe_gets

  print "Price: "
  price = safe_gets.to_f

  print "Status (planned/ongoing/completed/cancelled): "
  status = safe_gets

  Event.new(
    title: title,
    participants: participants,
    locations: locations,
    category: category,
    start_date: start_date,
    end_date: end_date,
    price: price,
    status: status
  )
end

begin
  begin
    manager.load_from_yaml(YAML_FILE)
  rescue
    manager.load_from_json(JSON_FILE)
  end

  loop do
    puts "\n=== MENU ==="
    puts "1. Add event"
    puts "2. List events"
    puts "3. Find by title"
    puts "4. Filter by category"
    puts "5. Filter by status"
    puts "6. Edit event"
    puts "7. Delete event"
    puts "8. Save to JSON"
    puts "9. Load from JSON"
    puts "10. Save to YAML"
    puts "11. Load from YAML"
    puts "0. Exit"

    print "Choose: "
    choice = gets.chomp.to_i

    case choice

    # CREATE
    when 1
      event = input_event
      id = manager.add_event(event)
      puts "Added with ID: #{id}"

    # LIST
    when 2
      manager.list_events

    # FIND
    when 3
      print "Enter title: "
      title = gets.chomp
      result = manager.find_by_title(title)
      manager.list_events(result)

    # FILTER CATEGORY
    when 4
      print "Enter category: "
      category = gets.chomp
      result = manager.filter_by_category(category)
      manager.list_events(result)

    # FILTER STATUS
    when 5
      print "Enter status: "
      status = gets.chomp
      result = manager.filter_by_status(status)
      manager.list_events(result)

    # EDIT
    when 6
      print "Enter ID to edit: "
      id = gets.chomp.to_i
      event = input_event
      manager.edit_event(id, event)

    # DELETE
    when 7
      print "Enter ID to delete: "
      id = gets.chomp.to_i
      manager.delete_event(id)

    # SAVE JSON
    when 8
      manager.save_to_json(JSON_FILE)
      puts "Saved to JSON"

    # LOAD JSON
    when 9
      manager.load_from_json(JSON_FILE)
      puts "Loaded from JSON"

    # SAVE YAML
    when 10
      manager.save_to_yaml(YAML_FILE)
      puts "Saved to YAML"

    # LOAD YAML
    when 11
      manager.load_from_yaml(YAML_FILE)
      puts "Loaded from YAML"

    # EXIT
    when 0
      break

    else
      puts "Wrong choice"
    end
  end

ensure
  manager.save_to_yaml(YAML_FILE)
  puts "Auto-saved to YAML"
end