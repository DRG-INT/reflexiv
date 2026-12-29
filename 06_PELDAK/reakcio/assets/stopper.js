/* Reakcióidő-mérő: a várakozás és az órája is a böngészőben van, a hálózat nem számít bele. */
window.stopper = {
  indit(szin) {
    clearTimeout(this.ora);
    this.zold = 0;
    szin("var");
    this.ora = setTimeout(() => {
      szin("most");
      requestAnimationFrame((t) => { this.zold = t; });
    }, 1000 + Math.random() * 2500);
  },
  allj(szin) {
    clearTimeout(this.ora);
    szin("all");
    return this.zold ? Math.round(performance.now() - this.zold) : -1;
  },
};
