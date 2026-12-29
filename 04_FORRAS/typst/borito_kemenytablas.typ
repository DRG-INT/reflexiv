#set page(width: 410.5mm, height: 282mm, margin: 0mm, fill: rgb("#191a2e"))
#set document(title: "Reflexív, borító", author: "Lizicska Péter Pál")
#set text(font: "Recursive Sans", lang: "hu", fill: rgb("#fbf8f1"), hyphenate: false)
#set par(justify: false)
#place(top + left, image("/01_BORITO_ELOZEK/hatkep_behajtas.jpg", width: 194mm))
#place(top + left, dx: 216.5mm, image("/01_BORITO_ELOZEK/boritokep_behajtas.jpg", width: 194mm))
#place(top + left, dx: 194mm, rect(width: 22.5mm, height: 283mm, fill: rgb("#a5203f")))
#place(top + left, dx: 240.5mm, dy: 31mm, text(size: 14pt, weight: 500)[Lizicska Péter Pál])
#place(top + left, dx: 239.5mm, dy: 42mm, text(top-edge: "cap-height", bottom-edge: "baseline", size: 52pt, weight: 800)[Reflexív])
#place(top + left, dx: 240.5mm, dy: 62mm, block(width: 128mm, text(size: 14pt, weight: 500)[Könyv a Reflexről, a Python-keretrendszerről, amelyben a böngésző is Python]))
#place(top + left, dx: 36mm, dy: 34mm, block(width: 132mm)[
  #text(size: 19pt, weight: 800, fill: rgb("#f6c65b"))[Mi történik, amikor megnyomsz egy gombot?]
  #v(2mm)
  #set text(font: "Konyv Serif", size: 11.8pt)
  #set par(leading: 0.68em, spacing: 1.05em)
  Az orvos a térded alá koppint, és a lábad kilendül. A jel megjárta a gerincvelőt, téged senki sem kérdezett. A Reflex ugyanígy épül fel: a gomb a böngészőben van, a döntés a kiszolgálón születik, és a kettő között egy nyitott vonal fut. Az egészet Pythonban írod.

Ötven fejezet az első számlálótól az éles kiszolgálóig. Közben felépül az Ügyelet, egy működő hibabejelentő: adatbázissal, belépéssel, élő táblával, képfeltöltéssel, próbákkal. A példák lefutottak a 0.12.1-es kiadáson, és a gép válasza ott áll alattuk.

Mérések a dróton, az üzenetek szó szerint, a nyitva felejtett ajtók, puskalap, hibaüzenetek, átállási tábla és feladatok megoldással.

  #v(2mm) #text(font: "Recursive Sans", size: 10.6pt, weight: 500)[Minősítés: doktrína]
])
#place(top + left, dx: 194mm, dy: 0mm, box(width: 22.5mm, height: 282mm, align(center + horizon, rotate(90deg, reflow: true, box(width: 212mm)[#set align(horizon)
#text(size: 17.0pt, weight: 800)[Reflexív] #h(1fr) #text(size: 12.0pt)[Lizicska Péter Pál]]))))
