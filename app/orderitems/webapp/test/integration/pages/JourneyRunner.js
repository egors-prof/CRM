sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"orderitems/test/integration/pages/OrderItemsList",
	"orderitems/test/integration/pages/OrderItemsObjectPage"
], function (JourneyRunner, OrderItemsList, OrderItemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('orderitems') + '/test/flp.html#app-preview',
        pages: {
			onTheOrderItemsList: OrderItemsList,
			onTheOrderItemsObjectPage: OrderItemsObjectPage
        },
        async: true
    });

    return runner;
});

