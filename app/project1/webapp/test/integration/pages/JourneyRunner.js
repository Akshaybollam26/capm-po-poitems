sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"project1/test/integration/pages/purchaseorderList",
	"project1/test/integration/pages/purchaseorderObjectPage",
	"project1/test/integration/pages/poitemsObjectPage"
], function (JourneyRunner, purchaseorderList, purchaseorderObjectPage, poitemsObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('project1') + '/test/flp.html#app-preview',
        pages: {
			onThepurchaseorderList: purchaseorderList,
			onThepurchaseorderObjectPage: purchaseorderObjectPage,
			onThepoitemsObjectPage: poitemsObjectPage
        },
        async: true
    });

    return runner;
});

