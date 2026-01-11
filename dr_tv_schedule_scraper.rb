# frozen_string_literal: true

require 'httparty'
require 'json'
require 'csv'

# Scrapes TV schedule data (structure-focused example)
class DrTvScheduleScraper
  URL = 'https://www.dr.dk/drtv/tv-guide'

  def fetch_page
    response = HTTParty.get(URL, headers: { 'User-Agent' => 'Mozilla/5.0' })
    response.body
  end

  # Simulated parsing (real page is JS-rendered)
  def parse_schedule
    [
      {
        channel: 'DR1',
        start_time: '18:30',
        end_time: '19:00',
        title: 'TV-Avisen'
      },
      {
        channel: 'DR2',
        start_time: '19:00',
        end_time: '20:00',
        title: 'Deadline'
      }
    ]
  end

  def call
    fetch_page
    parse_schedule
  end
end

# Handles exporting output
class ScheduleExporter
  def self.to_csv(data)
    CSV.open('schedule.csv', 'w') do |csv|
      csv << %w[Channel Start_Time End_Time Title]
      data.each do |program|
        csv << program.values
      end
    end
  end

  def self.to_json(data)
    File.write('schedule.json', JSON.pretty_generate(data))
  end
end

# Run script
scraper = DrTvScheduleScraper.new
schedule = scraper.call

puts "Programs found: #{schedule.size}"

ScheduleExporter.to_csv(schedule)
ScheduleExporter.to_json(schedule)

puts 'Output files created: schedule.csv, schedule.json'
