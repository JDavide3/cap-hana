const cds = require('@sap/cds');

module.exports = cds.service.impl(async function () {
  const { Products, Orders } = this.entities;

  this.on('READ', Products, async (req) => {
    const tx = cds.tx(req);
    return tx.run(SELECT.from(Products));
  });

  this.before('CREATE', Orders, async (req) => {
    const { product_ID, quantity } = req.data;

    const product = await SELECT.one.from(Products).where({ ID: product_ID });

    if (!product) {
      req.error(404, 'Prodotto non trovato');
    }

    if (product.stock < quantity) {
      req.error(400, 'Quantità richiesta non disponibile');
    }

    req.data.totalAmount = product.price * quantity;
  });

  
});