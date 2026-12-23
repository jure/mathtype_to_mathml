require "spec_helper"

RSpec.describe "embellished characters" do
  def accent(code, variation)
    mathtype = Nokogiri::XML(<<-XML)
      <root><mtef><equation_options>inline</equation_options><slot><char>
        <mt_code_value>#{code}</mt_code_value><variation>#{variation}</variation>
        <embell><embell>embHAT</embell></embell>
      </char></slot></mtef></root>
    XML
    MathTypeToMathML::Mover.new(mathtype).move
    MathTypeToMathML::CharReplacer.new(mathtype).replace
    stylesheet = File.expand_path("../../lib/transform.xsl", __FILE__)
    mover = Nokogiri::XSLT(File.open(stylesheet)).transform(mathtype).at_css("mover")
    mover.element_children.map { |child| [child.name, child.text] }
  end

  it "keeps a text mode character under its accent" do
    expect(accent("0x0069", "textmode")).to eq([["mtext", "i"], ["mo", "^"]])
    expect(accent("0x0032", "textmode")).to eq([["mtext", "2"], ["mo", "^"]])
  end

  it "keeps a math mode character under its accent" do
    expect(accent("0x0069", "mathmode")).to eq([["mi", "i"], ["mo", "^"]])
  end
end
