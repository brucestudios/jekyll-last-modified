require "jekyll"

module JekyllLastModified
  # Returns the last modified time as a Time object
  def last_modified_date(input, format = nil)
    # If input is a Jekyll Page or Document, we can get its last modified time
    # Otherwise, we try to get the file's mtime
    if input.respond_to?(:stat)
      # For Jekyll::Page and Jekyll::Document, they have a `path` method
      path = input.respond_to?(:path) ? input.path : input
      if File.exist?(path)
        mtime = File.mtime(path)
        if format.nil?
          mtime
        else
          mtime.strftime(format)
        end
      else
        # If the file doesn't exist, return the current time or nil? We'll return nil.
        nil
      end
    else
      # If it's not a Jekyll object, we try to treat it as a string path
      if File.exist?(input)
        mtime = File.mtime(input)
        if format.nil?
          mtime
        else
          mtime.strftime(format)
        end
      else
        nil
      end
    end
  end
end

Liquid::Template.register_filter(JekyllLastModified)
