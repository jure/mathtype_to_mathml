require "spec_helper"

RSpec.describe "matrix.xsl" do
  def rows(rows, cols, h_just)
    cells = (1..rows * cols).map { |n| "<slot><mn>#{n}</mn></slot>" }.join
    mathtype = Nokogiri::XML(<<-XML)
      <root><mtef><equation_options>inline</equation_options><slot><matrix>
        <h_just>#{h_just}</h_just><rows>#{rows}</rows><cols>#{cols}</cols>#{cells}
      </matrix></slot></mtef></root>
    XML
    stylesheet = File.expand_path("../../lib/transform.xsl", __FILE__)
    mathml = Nokogiri::XSLT(File.open(stylesheet)).transform(mathtype)
    mathml.css("mtr").map { |row| row.css("mtd").map { |cell| cell.text.strip.to_i } }
  end

  %w(left center right).each do |h_just|
    it "keeps the shape of #{h_just} aligned matrices" do
      expect(rows(2, 3, h_just)).to eq([[1, 2, 3], [4, 5, 6]])
      expect(rows(3, 2, h_just)).to eq([[1, 2], [3, 4], [5, 6]])
      expect(rows(3, 1, h_just)).to eq([[1], [2], [3]])
      expect(rows(1, 3, h_just)).to eq([[1, 2, 3]])
      expect(rows(2, 2, h_just)).to eq([[1, 2], [3, 4]])
    end
  end
end
