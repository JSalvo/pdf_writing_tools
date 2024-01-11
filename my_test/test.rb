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
#			#xml_object = PdfWritingTools::get_cleaned_xml_from_file("prova.xml")
#			#p xml_object.child

			#PdfWritingTools::draw_cell_fixed_height(pdf, 18.mm, y=2.cm, 174.mm, 15.mm, "Scrivi qualcosa!", {:align => :center, :valign => :center, :font_size => 12, :style => :italic, :border_color => "c49f63"})

			testo = "Testo lunghissimo senza gli a capi che mi serve per vedere se va a capo da solo " * 3

			#PdfWritingTools::draw_cell_auto_height(pdf, false, 1.cm, 15.cm, 3.cm, testo, {})

			#PdfWritingTools::draw_row_fixed_height(pdf, 2.cm, 20.cm, [3.cm, 4.cm, 50.mm], 1.cm, ["uno due tre", "due tre quattro", "cinque sei sette"], opts={})

			#PdfWritingTools::draw_row_auto_height(pdf, false, 2.cm, 22.cm, [3.cm, 4.cm, 50.mm], ["uno due tre", "due tre quattro", "cinque sei sette"], opts = {})

			PdfWritingTools::draw_row_auto_height(pdf, false, 2.cm, 23.cm, [3.cm, 4.cm, 50.mm], ["uno due tre", [{text: "Vediamo se funziona la possibilità di formattare in maniera selezionata", color: "ff0000"}], "cinque sei sette"], opts = {background_colors: ["ff0000"]})


			#PdfWritingTools::draw_xml_object(pdf, xml_object.child)
		end
	end
end
