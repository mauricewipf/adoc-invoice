require 'asciidoctor'
require 'asciidoctor/extensions'

Asciidoctor::Extensions.register do
  preprocessor do
    process do |document, reader|
      lines = reader.readlines
      resolved = lines.map do |line|
        10.times do
          break unless line.include?('{calc:')
          line = line.gsub(/\{calc:([^{}]+)\}/) do
            expr = $1.gsub(/(\d+),(\d+)/, '\1.\2')
            begin
              sprintf("%.2f", eval(expr))
            rescue
              "{calc:#{$1}}"
            end
          end
        end
        line
      end
      Asciidoctor::Reader.new(resolved)
    end
  end
end
