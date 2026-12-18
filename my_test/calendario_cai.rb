require "nokogiri"
require "prawn-svg"
require "pdf_writing_tools"
require "prawn/measurement_extensions"
require "date"

@colore = {}

@colore[:arancio] = "ffe5ce"
@colore[:azzurro] = "a0bae0"
@colore[:blu] = "3a52a5"
@colore[:rosso] = "ff0000"
@colore[:verde] = "00b43b"
@colore[:verde_scuro] = "009038"
@colore[:viola] = "9c0072"
@colore[:grigio] = "999999"


@colore[:scialpinismo] = "1A3D7B" # 100 85 25 0
@colore[:scialpinismo_ciaspolata] = "F09100" # 2 50 100 0

@colore[:scuola_scialpinismo] = "1A3D7B"

@colore[:scuola_alpinismo] = @colore[:verde_scuro]

@colore[:ciaspole] = "fb9c00"
@colore[:alpinismo] = @colore[:verde_scuro]
@colore[:formazione] = @colore[:scialpinismo_ciaspolata]

@colore[:escursionismo] = "3FA133" #  75 8 100 0
@colore[:escursionismo_sport] = "3FA133"


@colore[:date_da_ricordare] = "d01c2c"
@colore[:giornata_ecologica] = "039FD8" # 79 17 3 0
@colore[:ciclo_escursionismo] = "336A2A" # 80 35 100 25

@colore[:feriali] = "754B5C" # 30 60 25 50
@colore[:festivi] = "BC7995" # 30 60 25 0

#60 ciano
#25 magenta
#24 giallo
#5 nero

#85
#65
#25
#5

#info@tipografiabrenese.com




@sociale = {}

# GENNAIO
@sociale["2026-01-11"] = {nome: "GIORNATA ARTVA IN BAZENA (Formazione)", colore: @colore[:formazione], size: 7, font_color: "000000"}
@sociale["2026-01-18"] = {nome: "MONTE FORCELLINA (Sci Alpinismo)", colore: @colore[:scialpinismo], size: 7, font_color: "ffffff"}
@sociale["2026-01-29"] = {nome: "MONTE ALTISSIMO IN NOTTURNA (Sci / Ciaspole)", colore: @colore[:scialpinismo_ciaspolata], size: 7, font_color: "000000"}



# FEBBRAIO
@sociale["2026-02-07"] = {nome: "SOCIALE Scuola Sci Alpinismo in VAL GIOVO", colore: @colore[:scuola_scialpinismo], size: 7, font_color: "ffffff"}
@sociale["2026-02-08"] = {nome: "SOCIALE Scuola Sci Alpinismo in VAL GIOVO", colore: @colore[:scuola_scialpinismo], size: 7, font_color: "ffffff"}
@sociale["2026-02-21"] = {nome: "BAZENA IN NOTTURNA (Sci / Ciaspole)", colore: @colore[:scialpinismo_ciaspolata], size: 8, font_color: "000000"}


# MARZO
@sociale["2026-03-08"] = {nome: "CIMA GREM (Sci / Ciaspole)", colore: @colore[:scialpinismo_ciaspolata], size: 8, font_color: "ffffff"}
@sociale["2026-03-20"] = {nome: "ASSEMBLEA ANNUALE", colore: @colore[:date_da_ricordare], size: 8, font_color: "ffffff"}
@sociale["2026-03-22"] = {nome: "PALON DE LA MARE (Sci Alpinismo)", colore: @colore[:scialpinismo], size: 7, font_color: "ffffff"}

# APRILE
@sociale["2026-04-11"] = {nome: "SOCIALE Scuola Sci Alpinismo - BREITHORN OCCIDENTALE", colore: @colore[:scuola_scialpinismo], size: 6, font_color: "ffffff"}

@sociale["2026-04-12"] = [{nome: "PUNTA ALMANA", colore: @colore[:escursionismo], size: 6, font_color: "ffffff", half_up: true}]
@sociale["2026-04-12"] << {nome: "BREITHORN OCCIDENTALE", colore: @colore[:scuola_scialpinismo], size: 6, font_color: "ffffff", half_down: true}

#@sociale["2026-04-12"] = [{nome: "SOCIALE Scuola Sci Alpinismo - BREITHORN OCCIDENTALE", colore: @colore[:scuola_scialpinismo], size: 7, font_color: "ffffff", half_up: true}]
#@sociale["2025-04-13"] << {nome: "MALGA TAMBIONE", colore: @colore[:verde], size: 7, font_color: "ffffff", half_down: true}


# MAGGIO
@sociale["2026-05-10"] = {nome: "CIMA SPARAVERA (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-05-24"] = {nome: "MONTE SASNA (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}

# GIUGNO
@sociale["2026-06-13"] = {nome: "MANUTENZIONE SENTIERI", colore: @colore[:date_da_ricordare], size: 8, font_color: "ffffff"}
@sociale["2026-06-14"] = {nome: "MANUTENZIONE SENTIERI", colore: @colore[:date_da_ricordare], size: 8, font_color: "ffffff"}
@sociale["2026-06-21"] = {nome: "GITA IN COLLABORAZIONE CON I CAI DI VALLE CAMONICA - SEBINO", colore: @colore[:escursionismo], size: 6, font_color: "ffffff"}
@sociale["2026-06-27"] = {nome: "RIFUGIO SELLERIES E FORTE DI FENESTRELLE", colore: @colore[:escursionismo], size: 7, font_color: "ffffff"}
@sociale["2026-06-28"] = {nome: "RIFUGIO SELLERIES E FORTE DI FENESTRELLE", colore: @colore[:escursionismo], size: 7, font_color: "ffffff"}

# LUGLIO
@sociale["2026-07-04"] = {nome: "SOCIALE Scuola di Alpinismo: Adamello", colore: @colore[:scuola_alpinismo], size: 7, font_color: "ffffff"}
@sociale["2026-07-05"] = {nome: "SOCIALE Scuola di Alpinismo: Adamello", colore: @colore[:scuola_alpinismo], size: 7, font_color: "ffffff"}
@sociale["2026-07-12"] = {nome: "LAGO DEL MAT (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-07-19"] = {nome: "CIME AVERT-BENFIT-TIMOGNO (Escursionismo)", colore: @colore[:escursionismo], size: 7, font_color: "ffffff"}


#@sociale["2024-08-08"] = {nome: "AUGURI IRENEEEEEEE!!!", colore: "ffffff", size: 7, font_color: "ffffff"} #####

# AGOSTO
@sociale["2026-08-02"] = {nome: "CIMA ROVAIA (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-08-12"] = {nome: "NOTTE DELLO SPORTIVO A BRENO - Palestra di Arrampicata", colore: @colore[:scialpinismo_ciaspolata], size: 6, font_color: "ffffff"}
@sociale["2026-08-23"] = {nome: "PUNTA ERCAVALLO (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-08-30"] = {nome: "RIFUGIO BOZZI - PASSO DEL TONALE (MTB)", colore: @colore[:ciclo_escursionismo], size: 8, font_color: "ffffff"}

# SETTEMBRE
@sociale["2026-09-06"] = {nome: "MONTE MONOCCOLA (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-09-12"] = {nome: "MANUTENZIONE SENTIERI", colore: @colore[:date_da_ricordare], size: 8, font_color: "ffffff"}
@sociale["2026-09-20"] = {nome: "CIMA MOREN DALLA VIA DELLA CORDINA", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-09-27"] = {nome: "MONTE BRUFFIONE (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}

# OTTOBRE
@sociale["2026-10-04"] = {nome: "PASSO DEL TREMALZO (MTB)", colore: @colore[:ciclo_escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-10-11"] = {nome: "SANTA MESSA IN BAZENA", colore: @colore[:date_da_ricordare], size: 9, font_color: "ffffff"}
@sociale["2026-10-18"] = {nome: "VAL DI MELLO E ALPE PIODA (Escursionismo)", colore: @colore[:escursionismo], size: 8, font_color: "ffffff"}
@sociale["2026-10-25"] = {nome: "MONTE BRONZONE TOUR (MTB)", colore: @colore[:ciclo_escursionismo], size: 8, font_color: "ffffff"}

# NOVEMBRE
@sociale["2026-11-08"] = {nome: "GIORNATA ECOLOGICA", colore: @colore[:giornata_ecologica], size: 9, font_color: "000000"}




@current_month = 11
@current_year = 2026

@week_days = ["Domenica", "Lunedì", "Martedì", "Mercoledì", "Giovedì", "Venerdì", "Sabato"]
@month_names = ["gennaio", "febbraio", "marzo", "aprile", "maggio", "giugno", "luglio", "agosto", "settembre", "ottobre", "novembre", "dicembre" ]

# Dimensioni dell'intera pagina di calendario
@calendar_width = 21.cm
@calendar_height = (29.7 / 2.0).cm

# Bordi della pagina di calendario
@border_left = (1.5).cm
@border_right = (0.9).cm
@border_top = (5).cm
@border_bottom = 1.cm


# Bounding Box
@bb_x = @border_left
@bb_y = @calendar_height - @border_top

@bb_width = @calendar_width - @border_left - @border_right
@bb_height = @calendar_height - @border_top - @border_bottom


# Cella del giorno di calendario
@cell_day_top_padding = 0
@cell_day_padding = (0.5).mm

@cell_day_width = (@bb_width - (6*@cell_day_padding)) / 7.0
@cell_day_height = (@bb_height - (4*@cell_day_padding)) / 5.0

@little_cell_day_width = @cell_day_width / 7.0 * 1.5




@week_days_color = @colore[:feriali]
@holidays_color = @colore[:festivi]

# Colori della scritta centrale mese anno (es. marzo 2025)
@month_color = "000000"
@year_color = @holidays_color

@sunday_font_color = "000000"
@other_day_font_color = "ffffff"
@sunday_name_font_color = @colore[:feriali]

# Altezza del font utilizzato per scrivere il numero del giorno nella cella del calendario
@cell_day_font_size = 15


# Calcolo il numero di settimana di date rispetto al mese a cui appartiene e
# il numero di settimane nel mese a cui date appartiene
def week_month_of_date(date)
    week_in_this_month = 0
    week_month_of_date = 0
    current_month = date.month

    first_day_of_the_month = Date.new(date.year, date.month, 1)

    # Calcolo il lunedì e la domenica a cavallo del primo giorno del mese di date
    first_day_of_the_week = first_day_of_the_month - (first_day_of_the_month.wday - 1) % 7  
    last_day_of_the_week =  first_day_of_the_month + (6 - ((first_day_of_the_month.wday - 1) % 7))

    # Avanzo di settimana in settimana, fino a quando il lunedì di inizio settimana
    # e la domenica di fine settimana, non appartengono entrambe ad un mese diverso da quello
    # a cui appartiene date
    while (first_day_of_the_week.month == current_month or last_day_of_the_week.month == current_month) do
        week_in_this_month += 1
        

        if date >= first_day_of_the_week and date <= last_day_of_the_week
            week_month_of_date = week_in_this_month
        end

        first_day_of_the_week += 7
        last_day_of_the_week += 7
    end

    [week_month_of_date, week_in_this_month]
end


def start_day(year, month)
    first_day_of_the_month = Date.new(year, month, 1)    
    first_day_of_the_month - ((first_day_of_the_month.wday == 0) ? 6 : (first_day_of_the_month.wday - 1))
end

def write_week_days_names(pdf, x, y, font_size=10)
    (1..7).each do |i|
        font_color = (i%7 == 0) ? @sunday_name_font_color : "000000"
        
        day_name = @week_days[i%7]

        PdfWritingTools::draw_cell_fixed_height(
            pdf, 
            false,
            x, 
            y, 
            @cell_day_width, 
            h = font_size, 
            day_name, 
        opts={
            border_color: "ffffff", 
            pdf_height: @calendar_height, 
            pdf_width: @calendar_width,
            background_color: "ffffff",
            font_color: font_color,
            font_size: font_size,
            style: :bold
        }, auto_y=false)

        x +=  @cell_day_width + @cell_day_padding 
    end

end


def write_little_day_cell(pdf, x, y, dday)
    cell_little_day_width = 18
    cell_little_day_height = 12   

    font_color = "000000"
    
    if dday.wday == 0
        if @sunday_font_color == "ffffff"
            font_color = @year_color
        else
            font_color = @sunday_font_color
        end
    end
    
    font_size = 6
   
    PdfWritingTools::draw_cell_fixed_height(
        pdf, 
        false,
        x, 
        y, 
        cell_little_day_width, 
        cell_little_day_height, 
        [{text: dday.day.to_s}],
    opts={
        border_color: "ffffff", 
        pdf_height: @calendar_height, 
        pdf_width: @calendar_width,
        font_color: font_color,
        font_size: font_size,
        style: :bold
    }, auto_y=false, no_background: true)
end

def draw_little_month(pdf, year, month, x, y)
    cell_little_day_width = 18
    cell_little_day_height = 12   

    start_date = Date.new(year, month, 1)

    start_week_day = (start_date.wday - 1)%7

    while start_date.month == month do 
        (start_week_day..6).each do |i|
            write_little_day_cell(pdf, x + (i*(@little_cell_day_width)), y, start_date)
            start_date += 1  
            if start_date.month != month 
                break
            end      
        end
    
        start_week_day = 0
        y += cell_little_day_height
    end
end


# Scrive il giorno
def write_day_cell(pdf, x, y, dday, current_month)
    number_day_to_write = dday.day.to_s
    sociale_font_size = 7

    if dday.month == current_month 
        r = week_month_of_date(dday)
        
        if r[0] == 5 and r[1] == 6    
            if (dday + 7).month == current_month
                number_day_to_write = "#{dday.day.to_s} / #{(dday + 7).day.to_s}"
            end
        end    
    end

    day_color = (dday.wday == 0) ? @holidays_color : @week_days_color
    font_color = (dday.wday == 0) ? @sunday_font_color : @other_day_font_color
   
    if dday.month != current_month
        day_color = "ffffff"
        font_color = "dadada"
    end





    # Scrive il giorno con la sociale
    if @sociale.has_key?(dday.to_s)
        # Se in quel giorno ci sono due eventi...
        if @sociale[dday.to_s].kind_of?(Array)
            sociale_up = @sociale[dday.to_s][0] 
            sociale_down = @sociale[dday.to_s][1] 

            day_color = sociale_up[:colore]
            font_color = "ffffff"   
            sociale_font_size = sociale_up[:size]  
            sociale_font_color =  sociale_up[:font_color]  

            PdfWritingTools::draw_cell_fixed_height(
                pdf, 
                false,
                x, 
                y, 
                @cell_day_width, 
                @cell_day_height/2+3, 
                [{text: number_day_to_write, color: sociale_font_color}, {text: "\n#{(sociale_up[:nome])}", size: sociale_font_size, color: sociale_font_color}], # + (@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : ""),
            opts={
                border_color: "ffffff",
                pdf_height: @calendar_height, 
                pdf_width: @calendar_width,
                top_padding: @cell_day_top_padding,
                background_color: day_color,
                font_color: font_color,
                font_size: @cell_day_font_size,
                style: :bold
            }, auto_y=false)

            day_color = sociale_down[:colore]
            font_color = "ffffff"   
            sociale_font_size = sociale_down[:size]  
            sociale_font_color =  sociale_down[:font_color]  

            PdfWritingTools::draw_cell_fixed_height(
                pdf, 
                false,
                x, 
                y + (@cell_day_height/2)+4,
                @cell_day_width, 
                @cell_day_height/2-4, 
                [{text: "#{(sociale_down[:nome])}", size: sociale_font_size, color: sociale_font_color}], # + (@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : ""),
            opts={ 
                border_color: "ffffff", 
                pdf_height: @calendar_height, 
                pdf_width: @calendar_width,
                top_padding: @cell_day_top_padding+4,
                background_color: day_color,
                font_color: font_color,
                font_size: @cell_day_font_size,
                style: :bold,

            }, auto_y=false)
        
        
        else
            # Solo un evento in quel giorno

            day_color = @sociale[dday.to_s][:colore]
            font_color = "ffffff"   
            sociale_font_size = @sociale[dday.to_s][:size]  
            sociale_font_color =  @sociale[dday.to_s][:font_color]  

            PdfWritingTools::draw_cell_fixed_height(
                pdf, 
                false,
                x, 
                y, 
                @cell_day_width, 
                @cell_day_height, 
                [{text: number_day_to_write, color: sociale_font_color}, {text: "\n#{(@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : "")}", size: sociale_font_size, color: sociale_font_color}], # + (@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : ""),
            opts={
                border_color: "ffffff", 
                pdf_height: @calendar_height, 
                pdf_width: @calendar_width,
                top_padding: @cell_day_top_padding,
                background_color: day_color,
                font_color: font_color,
                font_size: @cell_day_font_size,
                style: :bold
            }, auto_y=false)
        end
    else
        PdfWritingTools::draw_cell_fixed_height(
            pdf, 
            false,
            x, 
            y, 
            @cell_day_width, 
            @cell_day_height, 
            [{text: number_day_to_write}, {text: "\n#{("")}", size: sociale_font_size, color: sociale_font_color}], # + (@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : ""),
        opts={
            border_color: "ffffff", 
            pdf_height: @calendar_height, 
            pdf_width: @calendar_width,
            top_padding: @cell_day_top_padding,
            background_color: day_color,
            font_color: font_color,
            font_size: @cell_day_font_size,
            style: :bold
        }, auto_y=false)
    end
    


    icona_ciclista = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/svg/ciclista.svg" 
    icona_sci = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/svg/sci_alpinista.svg" 
    icona_ciaspole = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/svg/ciaspolatore.svg" 



    #pdf.image icona_ciclista, :at => [x-(2.5).cm, y-(1.3).cm], :height => (5.295).mm 
        
    pdf.canvas do 
        pdf.bounding_box([x, ((29.7/2).cm - y) + @cell_day_height], :width => @cell_day_width, :height => @cell_day_height) do
            #pdf.image icona_sci, at: [2.cm, -1.mm], fit: [(5.295).mm,  (5.295).mm]
           # pdf.svg IO.read(icona_sci), at: [15.mm, -1.mm], height: (5.295).mm
           # pdf.svg IO.read(icona_ciaspole), at: [2.cm, -1.mm], height: (5.295).mm

        
        end          
    end

end

# Scrive il mese e l'anno sopra un calendarietto
def write_little_month_and_year(pdf, x, y, month, year)
    month_color = "000000"
    year_color = @year_color

    PdfWritingTools::draw_cell_fixed_height(
        pdf, 
        false,
        x, 
        y, 
        8.cm, 
        7.mm, 
        [{text: @month_names[month] + " "}, {text: year.to_s, size: 10, color: year_color, styles: [:bold]}], 
    opts={        
        border_color: "ffffff",
        pdf_height: @calendar_height, 
        pdf_width: @calendar_width,
        style: :bold
    }, auto_y=false, true)
end

# Scrive il mese e l'anno nella pagina del mese di calendario
def write_month_and_year(pdf, y, month, year)
    month_color = @month_color
    year_color = @year_color

    PdfWritingTools::draw_cell_auto_height(
        pdf, 
        false,
        0, 
        y, 
        @calendar_width, 
        @month_names[month-1], 
    opts={
        border_color: "ffffff", 
        pdf_height: @calendar_height, 
        pdf_width: @calendar_width,
        background_color: "ffffff",
        font_color: month_color,
        top_padding: 0,
        bottom_padding: 0,
        font_size: 28,
        style: :bold,
        align: :center
    }, auto_y=false)

    PdfWritingTools::draw_cell_auto_height(
        pdf, 
        false,
        0, 
        y+(10).mm, 
        @calendar_width, 
        year.to_s, 
    opts={
        border_color: "ffffff", 
        pdf_height: @calendar_height, 
        pdf_width: @calendar_width,
        background_color: "ffffff",
        font_color: year_color,
        top_padding: 0,
        bottom_padding: 0,
        font_size: 38,
        style: :bold,
        align: :center
    }, auto_y=false, no_background=true)
end


# Scrive il numerino della settimana, a sinistra della riga della settimana
# Se è la settimana 5 e il mese ha 6 settimane, scrive "5\n6"
def write_week_number(pdf, week_number, x, y, first_day_of_the_week)
    font_color = "000000"
    font_size = 9

    week_number_s = week_number.to_s

    r = week_month_of_date(first_day_of_the_week)
    if r[0] == 5 and r[1] == 6
        week_number_s = "#{week_number.to_s}\n#{(week_number+1).to_s}"
    end

    
    PdfWritingTools::draw_cell_fixed_height(
        pdf, 
        false,
        x, 
        y, 
        w=font_size*4, 
        h=font_size*4, 
        week_number_s, 
    opts={
        border_color: "ffffff", 
        pdf_height: @calendar_height, 
        pdf_width: @calendar_width,
        font_color: font_color,
        font_size: font_size,
        style: :bold
    }, auto_y=false, no_background=true)
end

Prawn::Document.generate("calendario.pdf", :page_size => [21.cm, (14.85).cm]) do |pdf|
	pdf.canvas do
		# Creo un bounding box, all'interno della pagina A4, così da definire i margini principali
		# Nota: margine inferiore sinistro del box, relativo al margine inferiore del pdf
		# Il bounding box, "trasla" il sistema di riferimento, così le altre primitive che
		# verranno succesivamente disegnate, si riferiranno al bounding box in cui sono
		# contenute

        # Copertina del primo anno del calendarietto. La copertina la facciamo fare alla tipografia
        if false 
            copertina = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/00-copertina.png" 
            pdf.image copertina, :at => [0, (29.7/2.0).cm], :width => 21.cm, height: (14.85).cm 
            
            firma = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/firma_martina_bazzoni-2.png" 
            pdf.image firma, :at => [15.cm, (2).cm], :width => 5.cm
        
            logo_nazionale = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/logo_cai_nazionale.png" 
            pdf.image logo_nazionale, :at => [(140).mm, (140).mm], :width => (50).mm

            logo_cai_breno = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/logo_cai_breno.png" 
            pdf.image logo_cai_breno, :at => [5.mm, (37).mm], :width => 5.cm
        end

        (1..12).each do |m|
            @current_month = m
            #pdf.start_new_page

            pdf.bounding_box([@bb_x, @bb_y], :width => @bb_width, :height => @bb_height) do
                pdf.font_families.update("DM-Sans" => {
                    :normal => "/home/gianmario/calendario/font/DM-Sans-Medium/dmsans/DMSans-Bold.ttf",
                    :italic => "/home/gianmario/calendario/font/DM-Sans-Medium/dmsans/DMSans-Bold.ttf",
                    :bold => "/home/gianmario/calendario/font/DM-Sans-Medium/dmsans/DMSans-Bold.ttf",
                    :bold_italic => "/home/gianmario/calendario/font/DM-Sans-Medium/dmsans/DMSans-Bold.ttf"
                })

                pdf.font("DM-Sans")
                dday = start_day(@current_year, @current_month)

                #write_little_day_cell(pdf, 2.cm, 2.cm, Date.today)



                cell_day_start_x_position = @border_left
                cell_day_x_position = cell_day_start_x_position
                cell_day_y_position = @border_top

            write_month_and_year(pdf, 15.mm, @current_month, @current_year)
                write_week_days_names(pdf, cell_day_start_x_position, cell_day_y_position - 18, font_size=10)
                (0...5).each do |w|
                    write_week_number(pdf, dday.cweek, cell_day_x_position - 7.mm, cell_day_y_position + (1/2.0)*@cell_day_height, dday)
                    (0...6).each do |d|
                        write_day_cell(pdf, cell_day_x_position, cell_day_y_position, dday, @current_month)    
                        cell_day_x_position +=  @cell_day_width + @cell_day_padding 

                        dday += 1
                    end

                    write_day_cell(pdf, cell_day_x_position, cell_day_y_position, dday, @current_month)    

                
                    cell_day_x_position = cell_day_start_x_position
                    cell_day_y_position += @cell_day_height + @cell_day_padding

                    dday += 1
                end
            end

            

            if @current_month - 1 > 0
            draw_little_month(pdf, @current_year, @current_month-1, @border_left, 10.mm + 5.mm)
            write_little_month_and_year(pdf, @border_left, 10.mm, @current_month-2, @current_year)

            end
            
            if @current_month + 1 < 13
            draw_little_month(pdf, @current_year, @current_month+1, @border_left + 5*@cell_day_width + @cell_day_width/2.0 + 5*@cell_day_padding, 10.mm + 5.mm)
            write_little_month_and_year(pdf, @border_left + 5*@cell_day_width + @cell_day_width/2.0 + 5*@cell_day_padding, 10.mm, @current_month+1-1, @current_year)

            end

            pdf.start_new_page

        end
	end
end




def rgb_to_hex(r, g, b)
  # Assicurati che i valori siano nell'intervallo 0-255
  r = [[0, r].max, 255].min
  g = [[0, g].max, 255].min
  b = [[0, b].max, 255].min
  
  # Converte ciascun componente in una stringa esadecimale a due cifre.
  # "%02X" è un formato di stringa:
  # - %: Inizia l'espressione di formato.
  # - 0: Riempie con zeri se necessario.
  # - 2: Assicura una larghezza minima di 2 caratteri.
  # - X: Converte in esadecimale (maiuscolo).
  
  r_hex = "%02X" % r
  g_hex = "%02X" % g
  b_hex = "%02X" % b
  
  # Concatena i componenti e aggiunge il prefisso '#'
  "##{r_hex}#{g_hex}#{b_hex}"
end