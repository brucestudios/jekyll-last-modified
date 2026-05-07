require "jekyll"

module Jekyll
  module LastModifiedFilter
    # Returns the last modified time of the file associated with the given Page/Document
    # Usage: {{ page | last_modified_date }}
    # Optional: {{ page | last_modified_date: "%Y-%m-%d" }}
    def last_modified_date(input, format = nil)
      return nil unless input.respond_to?(:path) && input.path

      site = @context.registers[:site]
      filepath = File.join(site.source, input.path)

      if File.exist?(filepath)
        mtime = File.mtime(filepath)
        if format
          mtime.strftime(format)
        else
          mtime
        end
      else
        # Fallback to the document's date if the source file doesn't exist (e.g., generated pages)
        input.date if input.respond_to?(:date)
      end
    rescue
      nil
    end
  end
end

Liquid::Template.register_filter(Jekyll::LastModifiedFilter)