#set page(width: 362.5mm, height: 246mm, margin: 0mm, fill: rgb("#191a2e"))
#set document(title: "Reflexív, borító", author: "Lizicska Péter Pál")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("#fbf8f1"), hyphenate: false)
#set par(justify: false)
#place(top + left, image("/03_KEPEK_RENDEREK/kesz/hatkep.jpg", width: 176mm))
#place(top + left, dx: 186.5mm, image("/03_KEPEK_RENDEREK/kesz/boritokep.jpg", width: 176mm))
#place(top + left, dx: 173mm, rect(width: 16.5mm, height: 247mm, fill: rgb("#a5203f")))
#place(top + left, dx: 205.5mm, dy: 16mm, text(size: 14pt, weight: 500)[Lizicska Péter Pál])
#place(top + left, dx: 204.5mm, dy: 27mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 52pt, weight: 800)[Reflexív])
#place(top + left, dx: 205.5mm, dy: 47mm, block(width: 128mm, text(size: 14pt, weight: 500)[Könyv a Reflexről, a Python-keretrendszerről, amelyben a böngésző is Python]))
#place(top + left, dx: 21mm, dy: 19mm, block(width: 134.0mm)[
  #text(size: 19pt, weight: 800, fill: rgb("#f6c65b"))[Mi történik, amikor megnyomsz egy gombot?]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 11.8pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  Az orvos a térded alá koppint, és a lábad kilendül. A jel megjárta a gerincvelőt, téged senki sem kérdezett. A Reflex ugyanígy épül fel: a gomb a böngészőben van, a döntés a kiszolgálón születik, és a kettő között egy nyitott vonal fut. Az egészet Pythonban írod.

Ötven fejezet az első számlálótól az éles kiszolgálóig. Közben felépül az Ügyelet, egy működő hibabejelentő: adatbázissal, belépéssel, élő táblával, képfeltöltéssel, próbákkal. A példák lefutottak a 0.12.1-es kiadáson, és a gép válasza ott áll alattuk.

Mérések a dróton, az üzenetek szó szerint, a nyitva felejtett ajtók, puskalap, hibaüzenetek, átállási tábla és feladatok megoldással.

  #v(2mm) #text(font: "Recursive Sans", size: 10.6pt, weight: 500)[Minősítés: doktrína]
])
#place(top + left, dx: 173mm, dy: 0mm, box(width: 16.5mm, height: 246mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 206mm)[#set align(horizon)
#text(size: 17.0pt, weight: 800)[Reflexív] #h(1fr) #text(size: 12.0pt)[Lizicska Péter Pál]]))))
