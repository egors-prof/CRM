sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"interactions/test/integration/pages/InteractionsList",
	"interactions/test/integration/pages/InteractionsObjectPage"
], function (JourneyRunner, InteractionsList, InteractionsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('interactions') + '/test/flp.html#app-preview',
        pages: {
			onTheInteractionsList: InteractionsList,
			onTheInteractionsObjectPage: InteractionsObjectPage
        },
        async: true
    });

    return runner;
});

