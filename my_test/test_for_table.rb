require "nokogiri"
require "prawn"
require "pdf_writing_tools"
require "prawn/measurement_extensions"


Prawn::Document.generate("test.pdf", :page_size => "A4") do |pdf|

	pdf.canvas do
		# Creo un bounding box, all'interno della pagina A4, così da definire i margini principali
		# Nota: margine inferiore sinistro del box, relativo al margine inferiore del pdf
		# Il bounding box, "trasla" il sistema di riferimento, così le altre primitive che
		# verranno succesivamente disegnate, si riferiranno al bounding box in cui sono
		# contenute
		pdf.bounding_box([(1.8).cm, (27.7).cm], :width => (17.4).cm, :height => (25.7).cm) do
			xml_object = PdfWritingTools::get_cleaned_xml_from_file("table.xml")
			PdfWritingTools::draw_xml_object(pdf, xml_object.child)
		end
	end

end
