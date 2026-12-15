# frozen_string_literal: true

require "test_helper"

describe DFS::Internal::Types::Boolean do
  describe ".coerce" do
    it "coerces true/false" do
      assert DFS::Internal::Types::Boolean.coerce(true)
      refute DFS::Internal::Types::Boolean.coerce(false)
    end

    it "coerces an Integer" do
      assert DFS::Internal::Types::Boolean.coerce(1)
      refute DFS::Internal::Types::Boolean.coerce(0)
    end

    it "coerces a String" do
      assert DFS::Internal::Types::Boolean.coerce("1")
      assert DFS::Internal::Types::Boolean.coerce("true")
      refute DFS::Internal::Types::Boolean.coerce("0")
    end

    it "passes through other values with strictness off" do
      obj = Object.new

      assert_equal obj, DFS::Internal::Types::Boolean.coerce(obj)
    end

    it "raises an error with other values with strictness on" do
      assert_raises DFS::Internal::Errors::TypeError do
        DFS::Internal::Types::Boolean.coerce(Object.new, strict: true)
      end
    end
  end
end
