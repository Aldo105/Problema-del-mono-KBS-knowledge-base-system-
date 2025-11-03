(defrule movimiento
  ?m <- (mono (posicion ventana))
  (mono (manos-ocupadas no))
  (caja (posicion esquina))
  =>
  (retract ?m)
  (assert (mono (posicion cerca-caja) (manos-ocupadas no)))
  (printout t "El mono se movio hacia la caja" crlf))


(defrule agarrar-caja
  ?m <- (mono(posicion cerca-caja))
  (mono(manos-ocupadas no))
  (caja(posicion esquina))
  =>
  (retract ?m)
  (assert(mono(manos-ocupadas si)))
  (assert(caja(posicion cerca-mono)))
  (printout t "El mono agarro la caja"crlf)
)

(defrule mover-caja
  ?m <- (mono(manos-ocupadas si))
  (caja (posicion cerca-mono))
  =>
  (retract ?m)
  (assert(mono (posicion abajo-bananas)))
  (printout t "El mono movio la caja abajo de las bananas"crlf)
)

(defrule colocar-caja
  ?m <- (mono (manos-ocupadas si))
  (mono (posicion abajo-bananas))
  (caja(posicion cerca-mono))
  =>
  (retract ?m)
  (assert(mono (manos-ocupadas no)))
  (assert(caja (posicion abajo-bananas)))
  (printout t "El mono coloco la caja"crlf)
)

(defrule agarrar-bananas
  ?m <- (mono (posicion abajo-bananas))
  (mono (manos-ocupadas no))
  (bananas (posicion colgadas))
  =>
  (retract ?m)
  (assert(mono (posicion arriba-caja)))
  (assert(bananas (posicion abajo)))
  (assert(mono (manos-ocupadas bananas)))
  (printout t "El mono agarro las bananas"crlf)
)

(defrule comer
  ?m <- (mono (posicion arriba-caja))
  (mono (manos-ocupadas bananas))
  (mono (comer no))
  =>
  (retract ?m)
  (assert(mono (posicion null)))
  (printout t "El mono se esta comiendo las bananas"crlf)
)