require "spec_helper"

RSpec.describe MathTypeToMathML::Mover do
  def char(code)
    "<char><mt_code_value>#{code}</mt_code_value><variation>mathmode</variation></char>"
  end

  def superscript(variation = "")
    "<tmpl><selector>tmSUP</selector>#{variation}<slot/><slot>#{char('0x0032')}</slot></tmpl>"
  end

  def convert(content)
    mathtype = Nokogiri::XML(<<-XML)
      <root><mtef><equation_options>inline</equation_options><slot>#{content}</slot></mtef></root>
    XML
    described_class.new(mathtype).move
    MathTypeToMathML::CharReplacer.new(mathtype).replace
    stylesheet = File.expand_path("../../lib/transform.xsl", __FILE__)
    Nokogiri::XSLT(File.open(stylesheet)).transform(mathtype)
  end

  it "gives a script at the start of an equation an empty base" do
    base, script = convert(superscript + char("0x0078")).at_css("msup").element_children
    expect(base.text.strip).to eq("")
    expect(script.text.strip).to eq("2")
  end

  it "gives a preceding script at the end of an equation an empty base" do
    pre = "<variation>tvSU_PRECEDES</variation>"
    expect(convert(char("0x0078") + superscript(pre)).text.gsub(/\s/, "")).to eq("x2")
  end

  it "still attaches a script to the character before it" do
    base, script = convert(char("0x0078") + superscript).at_css("msup").element_children
    expect(base.text.strip).to eq("x")
    expect(script.text.strip).to eq("2")
  end
end
