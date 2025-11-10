# app/models/task.rb

# We need this built-in Ruby library to create UUIDs
require "securerandom"

class Task < ApplicationRecord
  # This tells Rails to run our 'generate_uuid' method
  # right before it creates a new task
  before_create :generate_uuid

  private

  def generate_uuid
    # This assigns a new UUID to the 'id' field
    self.id = SecureRandom.uuid
  end
end
