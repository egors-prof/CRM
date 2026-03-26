const cds = require('@sap/cds')
const { SELECT, UPDATE } = cds.ql

module.exports = cds.service.impl(async function () {
  const { OrderItems, Orders, Customers, Products } = this.entities

  async function recalcOrderTotal(orderId) {
    if (!orderId) return
    const row = await SELECT.one
      .from(OrderItems)
      .columns`sum(quantity * priceAtOrder) as total`
      .where({ parent_ID: orderId })
    const total = row?.total ?? 0
    await UPDATE(Orders).set({ totalAmount: total }).where({ ID: orderId })
    const order = await SELECT.one.from(Orders).columns('customer_ID').where({ ID: orderId })
    if (order?.customer_ID) await recalcCustomerSpend(order.customer_ID)
  }

  async function recalcCustomerSpend(customerId) {
    if (!customerId) return
    const row = await SELECT.one
      .from(Orders)
      .columns`sum(totalAmount) as total`
      .where({ customer_ID: customerId })
      .and`status <> 'Canceled'`
    const total = row?.total ?? 0
    await UPDATE(Customers).set({ totalSpend: total }).where({ ID: customerId })
  }

  this.before('CREATE', 'OrderItems', async (req) => {
    const row = req.data
    if (row && (row.priceAtOrder == null || row.priceAtOrder === 0) && row.product_ID) {
      const p = await SELECT.one.from(Products).columns('price').where({ ID: row.product_ID })
      if (p?.price != null) row.priceAtOrder = p.price
    }
  })

  this.before('DELETE', 'OrderItems', async (req) => {
    const row = await SELECT.one.from(OrderItems).columns('parent_ID').where(req.data)
    req._recalcOrderId = row?.parent_ID
  })

  this.after(['CREATE', 'UPDATE'], 'OrderItems', async (data, req) => {
    const rows = Array.isArray(data) ? data : data ? [data] : []
    const ids = new Set()
    for (const row of rows) {
      if (row?.parent_ID) ids.add(row.parent_ID)
    }
    for (const id of ids) await recalcOrderTotal(id)
  })

  this.after('DELETE', 'OrderItems', async (data, req) => {
    const id = req._recalcOrderId
    if (id) await recalcOrderTotal(id)
  })

  this.before('UPDATE', 'Orders', async (req) => {
    const id = req.data?.ID
    if (!id) return
    const row = await SELECT.one.from(Orders).columns('customer_ID').where({ ID: id })
    req._prevCustomerId = row?.customer_ID
  })

  this.before('DELETE', 'Orders', async (req) => {
    const id = req.data?.ID
    if (!id) return
    const row = await SELECT.one.from(Orders).columns('customer_ID').where({ ID: id })
    req._deletedCustomerId = row?.customer_ID
  })

  this.after(['CREATE', 'UPDATE'], 'Orders', async (data, req) => {
    const rows = Array.isArray(data) ? data : data ? [data] : []
    const ids = new Set()
    for (const row of rows) {
      if (row?.customer_ID) ids.add(row.customer_ID)
    }
    if (req._prevCustomerId) ids.add(req._prevCustomerId)
    for (const id of ids) await recalcCustomerSpend(id)
  })

  this.after('DELETE', 'Orders', async (data, req) => {
    const id = req._deletedCustomerId
    if (id) await recalcCustomerSpend(id)
  })
})

cds.on('served', async () => {
  const { OrderItems, Orders, Customers } = cds.entities('CRMService')
  const parents = await SELECT.from(OrderItems).columns('parent_ID')
  const orderIds = [...new Set(parents.map((p) => p.parent_ID).filter(Boolean))]
  for (const oid of orderIds) {
    const row = await SELECT.one
      .from(OrderItems)
      .columns`sum(quantity * priceAtOrder) as total`
      .where({ parent_ID: oid })
    const total = row?.total ?? 0
    await UPDATE(Orders).set({ totalAmount: total }).where({ ID: oid })
  }
  const customers = await SELECT.from(Customers).columns('ID')
  for (const { ID: cid } of customers) {
    const row = await SELECT.one
      .from(Orders)
      .columns`sum(totalAmount) as total`
      .where({ customer_ID: cid })
      .and`status <> 'Canceled'`
    const total = row?.total ?? 0
    await UPDATE(Customers).set({ totalSpend: total }).where({ ID: cid })
  }
})
