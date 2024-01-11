# Questo modulo, si occupa di


# Le action, definiscono, cosa deve essere fatto (scritto, colorato, disegnato) nel pdf
# La forma di una action è una coppia (nome_action, dati_per_la_action)
# L'esecuzione di una action consiste nel realizzare la action usando i dati ad essa associati
# Quando l'oggetto xml che rappresenta il mio documento pdf da realizzare viene processato,
# viene creata una catena (lista) di action.
# Alcune action consecutive, possono essere "fuse" tra loro in un'unica action, così da
# efficientare il processo di scrittura del file pdf (eseguire singolarmente le action di
# scrittura testo ad esempio, rallenta molto la scrittura del pdf).
# Ogni singola action, viene poi eseguita, utilizzando le funzioni di prawn.

# Nella parte PUBLIC di questa classe, inserire solo metodi che generino action (ma non le eseguono)
# La classe PdfWritingToolsProcess, userà i metodi pubblic di questa classe per generare
# una list di action. Fornendo la lista di actions al metodo
# PdfWritingToolsActions.execute_actions, verrà dato il via all'esecuzione delle actions...

# Nella parte PRIVATE di questa classe, inserire solo metodi che eseguano le action (
# ossia che realizzino la scrittura del pdf)
# ... le singole actions, verrano eseguite tramite i metodi privati di questa classe

module PdfWritingToolsActions
  # Esegue le azioni, andando a concatenare quelle "contigue" nella lista,
  # che riguardano la scrittura di testo.
  # La lista actions, in sostanza comprende più azioni. Quelle contigue che riguardano
  # la scrittura di testo, non vanno eseguite singolarmente, ma devono essere "fuse"
  # e poi eseguite. Le action che riguardano la "scrittura" di un immagine invece, non
  # possono essere fuse, pertanto vanno eseguite singolarmente
  def self.execute_actions(pdf, actions, last_actn_name, data)
    actions.each do |action|
      if action[:action_name] == :draw_formatted_text
        last_actn_name, data = text_action(pdf, action, last_actn_name, data)
      elsif action[:action_name] == :draw_image
        last_actn_name, data = img_action(pdf, action, last_actn_name, data)
      elsif action[:action_name] == :draw_tr
        last_actn_name, data = draw_tr(pdf, action, last_actn_name, data)
      end
    end

    # Disegno l'ultima action della lista
    execute_action(pdf, last_actn_name, data)
  end

  # Questa action contiene istruzioni per disegnare un "a capo" nel PDF
  def self.new_line_action
    [{ action_name: :draw_formatted_text, data: [{ text: "\n" }] }]
  end

  # Per "atomic_text" si intende testo che non contiene ulteriore "struttura"
  # pesudo html
  def self.atomic_text_action(atomic_text)
    [{ action_name: :draw_formatted_text, data: [{ text: atomic_text }] }]
  end

  # Questa action, contiene istruzioni per disegnare nel pdf
  # indent_spaces spazi, in modo da creare degli extra spazi,
  # utili per i rientri
  def self.indent_action(indent_spaces = 4)
    [{
      action_name: :draw_formatted_text,
      data: [
        { text: Prawn::Text::NBSP * indent_spaces,
          styles: %i[bold white] }
      ]
    }]
  end

  # Questa action, contiene istruzioni per disegnare un "bullet", ossia
  # un oggetto grafico, tipo un segno di spunta accanto all'elemento di
  # una lista
  def self.bullet_action
    [
      {
        action_name: :draw_image,
        data:
        {
          url: File.expand_path("../../assets/bullet.png", __FILE__)
          # Pallino
        }
      }
    ]
  end

  def self.tr_action(xml_obj=nil, widths=nil)
    text = "<tr><td>Uno</td><td>Due</td><td>Tre</td><td>Quattro</td></tr>"
    widths = [2.cm, 2.cm, 3.cm, 4.cm]
    xml_obj = Nokogiri::XML(text)
    [
      {
        action_name: :draw_tr,
        data:
        {
          xml_obj: xml_obj,
          widths: widths
        }
      }
    ]
  end



  private

  # Funzione di Prawn che devo capir bene come utilizzare per la generazione
  # delle tabelle

  ####### FORMATTED TEXT BOX (formatted_text_box)
  # formatted_text_box
  # https://prawnpdf.org/docs/0.11.1/Prawn/Text/Formatted.html

  # Accetta due parametri: un array di dizionari e (facoltativo) un dizionario di opzioni

  # ARRAY DI DIZIONARI
  # Ciascun dizionario, contiene il testo da disegnare e informazioni su come
  # formattarlo.

  # DIZIONARIO DI OPZIONI

  # Come disegnare testo formattato
  # Posso usare due metodi

    # (entrambi i metodi alla fine, forniscono informazioni sull'altezza del BOX
    # disegnato e sul testo eventualmente non disegnato)

    ##### METODO 1 - In un'unica fase
    # Utilizzo una funzione di convenienza che disegna immediatamente nel pdf:
    # formatted_text_box

    ##### METODO 2 - In due fasi
    # - Genero un oggetto con gli stessi parametri di formatted_text_box:
    #       oggetto = Prawn::Text::Formatted.new(array_di_dizionari, dizionario_di_opzioni)
    # - Eseguo il rendering dell'oggetto
    #       formatted_text_not_rendered_or_overflow = oggetto.render(:dry_run => false)
    #       oggetto.height # altezza del box
    #
    # :dry_run true o false, mi permette di scrivere nel pdf o simulare la scrittura
    # così da avere informazioni sulla dimensione del box da disegnare senza disegnarlo
    # effettivamente. Perché?
    # Supponiamo di dover disegnare la riga di una tabella, dove ciascuna cella
    # della riga, contenga del testo formattato. Le celle della riga possono avere
    # larghezze differenti, ma devono avere tutte la stessa altezza... ma quale
    # altezza? Se definisco un'altezza fissa, c'è la possibilità che testo in
    # eccesso all'interno di una cella venga tagliato, oppure che ci sia troppo
    # spazio non utilizzato in tutte le celle (il che è visivamente brutto).
    # Se utilizzo l'autoridimensionamento del formatted_text_box, offerto da prawn,
    # avrò ciascuna cella con un altezza differente... Utilizzando invece la
    # "simulazione", prima disegno (in modalità simulata :dry_run => true) la
    # riga delle tabella con celle ad altezza autoridimensionata, in questo modo
    # posso capire qual'è l'altezza di cella massima e se una di queste celle
    # provoca un salto pagina (nel disegno di box autoridimensionati, l'Altezza
    # del box, non eccede il salto pagina ed il testo che non può essere disegnato
    # a causa del salto pagina, mi viene restituito dalla funzione di rendering).
    # Successivamente disegno la riga vera e propria,
    # questa volta, indicando un'altezza fissa per ciascuna cella (l'altezza massima
    # di cella ottenuta nella simulazione).

    # Esegue un'azione, andando a scrivere del testo nel PDF, oppure un'immagine
    def self.execute_action(pdf, action_name, data)
      if action_name == :draw_formatted_text
        pdf.formatted_text(data, align: :left)
      elsif action_name == :draw_image
        # Il testo disegnato dopo un immagine, non appare allineato. Per questo
        # motivo, disegno l'immagine un' po' prima di dove è previsto (spostando il cursore)
        # per poi ripristinare la posizione originaria del cursore.

        # L'operazione di cui sopra, non va eseguita a fondo pagina, altrimenti,
        # il salto pagina automatico crea problemi sulla realizzazione del pdf,
        # quindi...

        # Se la posizione del cursore (misurata, dal fondo margine di pagina)
        # è inferiore ad un cm, mi sposto direttamente sulla nuova pagina..
        if pdf.cursor <= 1.cm
          pdf.start_new_page
        end

        current_cursor_position = pdf.cursor
        # Anticipo il disegno dell'immagine spostando il cursore di n unità verso
        # l'alto
        n = 0
        pdf.move_cursor_to(current_cursor_position - n)

        # Disegno l'immagine (al momento questo metodo disegna solo il "bullet" degli elenchi)
        pdf.image(data[:url], height: 6, width: 6)

        # Ripristino la posizione originaria del cursore, in modo che il testo
        # sia allineato all'immagine preceente
        pdf.move_cursor_to(current_cursor_position)
      elsif action_name == :draw_tr
        xml_obj = data[:xml_obj]
        widths = data[:widths]

        current_cursor_position = 297.mm - pdf.cursor

        PdfWritingTools::draw_row_auto_height(pdf, false, 2.cm, current_cursor_position, widths, ["uno", "due", "tre", "quattro"], opts = {}, true)
      end
    end

    # Esegue last_action, oppure concatena i dati di action e di last_action
    # action: azione "corrente"
    # last_action_name: nome dell'azione che precede l'azione corrente
    # data: dati dell'azione che precede l'azione corrente
    def self.text_action(pdf, action, last_action_name, data)
      if last_action_name.nil?
        # Prima azione della lista (last_action_name = nil), quindi per ora
        # nessun concatenamento di dati
        data = action[:data]
      elsif last_action_name == :draw_formatted_text
        # La action attuale richiede di "disegnare" testo formattato, come l'ultima azione
        # quindi, concateno i dati di questa action, con quelli dell'ultima action
        data += action[:data]
      else
        # La action attuale, differisce dall'ultima, quindi eseguo l'ultima action (che sarà
        # un'immagine visto che quella attuale è il disegno di testo) e produco i dati di
        # quella corrente
        execute_action(pdf, last_action_name, data)
        data = action[:data]
      end

      [:draw_formatted_text, data]
    end

    # Mentre la "scrittura/disegno" del testo, puo' essere "concatenato", nel caso
    # delle immagini no. Una action sull' immagine pertanto, interrompe la
    # possibilita' di concatenare i data delle action di testo. Quindi, eseguo
    # in ogni caso last_action, a meno che last_action non sia nil (ossia action
    # e' la prima azione della lista)
    def self.img_action(pdf, action, last_action_name, data)
      execute_action(pdf, last_action_name, data) unless last_action_name.nil?
      [:draw_image, action[:data]]
    end


    def self.draw_tr(pdf, action, last_action_name, data)
      execute_action(pdf, last_action_name, data) unless last_action_name.nil?
      [:draw_tr, action[:data]]
    end
end
