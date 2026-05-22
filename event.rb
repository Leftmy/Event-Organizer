class Event
  attr_accessor :title, :participants, :locations,
                :category, :start_date, :end_date,
                :price, :status

  def initialize(title:, participants:, locations:, category:, start_date:, end_date:, price:, status: "planned")
    @title = title
    @participants = participants
    @locations = locations
    @category = category
    @start_date = start_date
    @end_date = end_date
    @price = price
    @status = status
  end

  def to_h
    {
      title: title,
      participants: participants,
      locations: locations,
      category: category,
      start_date: start_date,
      end_date: end_date,
      price: price,
      status: status
    }
  end

  def self.from_h(hash)
    new(
      title: hash[:title] || hash['title'],
      participants: hash[:participants] || hash['participants'],
      locations: hash[:locations] || hash['locations'],
      category: hash[:category] || hash['category'],
      start_date: hash[:start_date] || hash['start_date'],
      end_date: hash[:end_date] || hash['end_date'],
      price: hash[:price] || hash['price'],
      status: hash[:status] || hash['status'] || "planned"
    )
  end
end