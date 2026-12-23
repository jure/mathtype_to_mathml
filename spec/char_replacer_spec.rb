require "spec_helper"

RSpec.describe MathTypeToMathML::CharReplacer do
  def convert(code)
    mathtype = Nokogiri::XML(<<-XML)
      <root><mtef><equation_options>inline</equation_options><slot><char>
        <mt_code_value>#{code}</mt_code_value><variation>mathmode</variation>
      </char></slot></mtef></root>
    XML
    described_class.new(mathtype).replace
    stylesheet = File.expand_path("../../lib/transform.xsl", __FILE__)
    element = Nokogiri::XSLT(File.open(stylesheet)).transform(mathtype).at_css("mrow > *")
    [element.name, element["mathvariant"], element.text]
  end

  {
    "0xF000" => ["mi", "fraktur", "A"],
    "0xF080" => ["mi", "double-struck", "A"],
    "0xF0C1" => ["mn", "double-struck", "1"],
    "0xF100" => ["mi", "script", "A"],
    "0xEE04" => ["mo", nil, "\u02DC"],
    "0xEE07" => ["mo", nil, "^"],
    "0xEE0A" => ["mo", nil, "\u2322"]
  }.each do |code, expected|
    it "leaves #{code} to the stylesheet" do
      expect(convert(code)).to eq(expected)
    end
  end
end
