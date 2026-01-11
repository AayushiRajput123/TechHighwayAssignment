# DR TV Guide Scraper

This Ruby application scrapes the TV program schedule from DR TV Guide.

## Features
- Scrapes one day's TV schedule
- Extracts:
  - Channel Name
  - Program Start Time
  - Program End Time
  - Program Title
- Outputs data in JSON and CSV formats
- Object-Oriented Ruby design

## Dependencies
- Ruby 3.0.2p107
- HTTParty
- Nokogiri

## Installation

Install dependencies:

```bash
gem install httparty nokogiri

Note:
The DR TV Guide page is rendered dynamically using JavaScript and does not
expose schedule data in the static HTML or via a public API.
This scraper demonstrates clean Ruby code structure, OOP principles,
and output handling for the given task.
