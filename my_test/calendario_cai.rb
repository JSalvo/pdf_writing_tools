require "nokogiri"
require "prawn"
require "pdf_writing_tools"
require "prawn/measurement_extensions"
require "date"

@colore = {}

@colore[:arancio] = "ffe5ce"
@colore[:azzurro] = "a0bae0"
@colore[:blu] = "3a52a5"
@colore[:rosso] = "ff0000"
@colore[:verde] = "00c24c"
@colore[:verde_scuro] = "009038"
@colore[:viola] = "9c0072"
@colore[:grigio] = "999999"



@sociale = {}
@sociale["2024-01-14"] = {nome: "GIORNATA ARTVA E AUTOSOCCORSO", colore: @colore[:arancio], size: 7, font_color: "000000"}
@sociale["2024-01-25"] = {nome: "MONTE ALTISSIMO IN NOTTURNA", colore: @colore[:azzurro], size: 7, font_color: "ffffff"}

@sociale["2024-01-27"] = {nome: "SCI ALPINISMO: CIMA SAXNER", colore: @colore[:blu], size: 7, font_color: "ffffff"}
@sociale["2024-01-28"] = {nome: "SCI ALPINISMO: MONTE MURO", colore: @colore[:blu], size: 7, font_color: "ffffff"}

@sociale["2024-02-04"] = {nome: "CIMA ROMA", colore: @colore[:azzurro], size: 7, font_color: "ffffff"}
@sociale["2024-02-24"] = {nome: "BAZENA IN NOTTURNA", colore: @colore[:azzurro], size: 7, font_color: "ffffff"}

@sociale["2024-03-10"] = {nome: "CIASPOLE: PIANACCIO DA GRANO", colore: @colore[:azzurro], size: 7, font_color: "ffffff"}
@sociale["2024-03-15"] = {nome: "ASSEMBLEA ANNUALE", colore: @colore[:rosso], size: 7, font_color: "ffffff"}

@sociale["2024-04-13"] = {nome: "SCI ALPINISMO: PIZ BUIN", colore: @colore[:azzurro], size: 7, font_color: "ffffff"}
@sociale["2024-04-14"] = {nome: "SCI ALPINISMO: PIZ BUIN", colore: @colore[:azzurro], size: 7, font_color: "ffffff"}
 
@sociale["2024-05-12"] = {nome: "FERRATA GAMMA_1, PIZZO D'ERNA", colore: @colore[:verde], size: 7, font_color: "ffffff"}
@sociale["2024-05-26"] = {nome: "RIFUGIO OLMO E MARMITTE DEI GIGANTI", colore: @colore[:verde], size: 7, font_color: "ffffff"}
@sociale["2024-06-09"] = {nome: "FERRATA BURRONE GIOVANNELLI", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-06-22"] = {nome: "MANUTENZIONE SENTIERI: SENTIERO IRENE GATTI", colore: @colore[:rosso], size: 6, font_color: "ffffff"}

@sociale["2024-06-23"] = {nome: "GITA IN COLLABORAZIONE CON I CAI DI VALLE CAMONICA - SEBINO", colore: @colore[:verde], size: 6, font_color: "ffffff"}
@sociale["2024-06-30"] = {nome: "LAGO DELLA SORBA E PASSO PORTA DI STABIO", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-07-06"] = {nome: "DOLOMITI: SASSOLUNGO", colore: @colore[:verde], size: 7, font_color: "ffffff"}
@sociale["2024-07-07"] = {nome: "DOLOMITI: VAL DI FASSA", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-07-13"] = {nome: "MANUTENZIONE SENTIERI: BRUFFIONE", colore: @colore[:rosso], size: 7, font_color: "ffffff"}

@sociale["2024-07-21"] = {nome: "LAGO DI GANA IN VAL SALARNO", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-07-27"] = {nome: "SOCIALE SCUOLA ALPINISMO CIMA BRENTA", colore: @colore[:verde_scuro], size: 7, font_color: "ffffff"}
@sociale["2024-07-28"] = {nome: "SOCIALE SCUOLA ALPINISMO CIMA BRENTA", colore: @colore[:verde_scuro], size: 7, font_color: "ffffff"}

@sociale["2024-08-04"] = {nome: "FERRATA: SENTIERO BENINI", colore: @colore[:verde], size: 7, font_color: "ffffff"}

#@sociale["2024-08-08"] = {nome: "AUGURI IRENEEEEEEE!!!", colore: "ffffff", size: 7, font_color: "ffffff"}



@sociale["2024-08-24"] = {nome: "PRESANELLA DA VAL NAMBRONE", colore: @colore[:verde], size: 7, font_color: "ffffff"}
@sociale["2024-08-25"] = {nome: "PRESANELLA DA VAL NAMBRONE", colore: @colore[:verde], size: 7, font_color: "ffffff"}


@sociale["2024-09-06"] = {nome: "SENTIERO ROMA", colore: @colore[:verde], size: 7, font_color: "ffffff"}
@sociale["2024-09-07"] = {nome: "SENTIERO ROMA", colore: @colore[:verde], size: 7, font_color: "ffffff"}
@sociale["2024-09-08"] = {nome: "SENTIERO ROMA", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-09-15"] = {nome: "CIMON DE’ LA BAGOZZA", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-09-22"] = {nome: "CIMA NERA E LAGHI DEL CARESER", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-10-06"] = {nome: "SENTIERO DELLE GENZIANE", colore: @colore[:verde], size: 7, font_color: "ffffff"}

@sociale["2024-10-13"] = {nome: "S. MESSA IN BAZENA", colore: @colore[:rosso], size: 7, font_color: "ffffff"}


@sociale["2024-10-20"] = {nome: "MTB: PERIPLO DEL MONTE PAGANO", colore: @colore[:viola], size: 7, font_color: "ffffff"}
@sociale["2024-10-27"] = {nome: "GIORNATA ECOLOGICA", colore: "dada19", size: 7, font_color: "555555"}




@current_month = 10
@current_year = 2024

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


@week_days_color = "dfdfdf"
@holidays_color = "f5e0e3"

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
        font_color = (i%7 == 0) ? "ff0000" : "000000"
        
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
        font_color = "ff0000"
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
    font_color = (dday.wday == 0) ? "ff0000" : "000000"
   
    if dday.month != current_month
        day_color = "ffffff"
        font_color = "dadada"
    end


    if @sociale.has_key?(dday.to_s) == true
        day_color = @sociale[dday.to_s][:colore]
        font_color = "ffffff"   
        sociale_font_size = @sociale[dday.to_s][:size]  
        sociale_font_color =  @sociale[dday.to_s][:font_color]  
    end

    PdfWritingTools::draw_cell_fixed_height(
        pdf, 
        false,
        x, 
        y, 
        @cell_day_width, 
        @cell_day_height, 
        [{text: number_day_to_write}, {text: "\n#{(@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : "")}", size: sociale_font_size, color: sociale_font_color}], # + (@sociale.has_key?(dday.to_s) ? @sociale[dday.to_s][:nome] : ""),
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

    if false 
    if dday.to_s == "2024-08-08"
        cuore = "/home/gianmario/Desktop/Git/pdf_writing_tools/cuore.png" 
        pdf.image cuore, :at => [x-(2.5).cm, y-(1.3).cm], :width => 1.cm  
    end
    end

end

# Scrive il mese e l'anno sopra un calendarietto
def write_little_month_and_year(pdf, x, y, month, year)
    month_color = "000000"
    year_color = "ff0000"

    PdfWritingTools::draw_cell_fixed_height(
        pdf, 
        false,
        x, 
        y, 
        8.cm, 
        7.mm, 
        [{text: @month_names[month] + " "}, {text: year.to_s, size: 10, color: "ff0000", styles: [:bold]}], 
    opts={        
        border_color: "ffffff",
        pdf_height: @calendar_height, 
        pdf_width: @calendar_width,
        style: :bold
    }, auto_y=false, true)
end

# Scrive il mese e l'anno nella pagina del mese di calendario
def write_month_and_year(pdf, y, month, year)
    month_color = "000000"
    year_color = "ff0000"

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

        copertina = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/00-copertina.png" 
        pdf.image copertina, :at => [0, (29.7/2.0).cm], :width => 21.cm, height: (14.85).cm 
        
        firma = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/firma_martina_bazzoni-2.png" 
        pdf.image firma, :at => [15.cm, (2).cm], :width => 5.cm
     
        logo_nazionale = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/logo_cai_nazionale.png" 
        pdf.image logo_nazionale, :at => [(140).mm, (140).mm], :width => (50).mm

        logo_cai_breno = "/home/gianmario/Desktop/Git/pdf_writing_tools/my_test/img_cal/logo_cai_breno.png" 
        pdf.image logo_cai_breno, :at => [5.mm, (37).mm], :width => 5.cm

        (1..12).each do |m|
            @current_month = m
            pdf.start_new_page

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
            draw_little_month(pdf, 2024, @current_month-1, @border_left, 10.mm + 5.mm)
            write_little_month_and_year(pdf, @border_left, 10.mm, @current_month-2, @current_year)

            end
            
            if @current_month + 1 < 13
            draw_little_month(pdf, 2024, @current_month+1, @border_left + 5*@cell_day_width + @cell_day_width/2.0 + 5*@cell_day_padding, 10.mm + 5.mm)
            write_little_month_and_year(pdf, @border_left + 5*@cell_day_width + @cell_day_width/2.0 + 5*@cell_day_padding, 10.mm, @current_month+1-1, @current_year)

            end
        end
	end
end




