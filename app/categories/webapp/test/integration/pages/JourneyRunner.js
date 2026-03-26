sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"categories/test/integration/pages/CategoriesList",
	"categories/test/integration/pages/CategoriesObjectPage"
], function (JourneyRunner, CategoriesList, CategoriesObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('categories') + '/test/flp.html#app-preview',
        pages: {
			onTheCategoriesList: CategoriesList,
			onTheCategoriesObjectPage: CategoriesObjectPage
        },
        async: true
    });

    return runner;
});

