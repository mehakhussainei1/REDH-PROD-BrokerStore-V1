define('BrokerStore.ei1.StandardPage.View', [
    'brokerstore_standard_page.tpl',
    'Backbone',
    'BrokerStore.ei1.ReefHealth.Model',
    'jQuery'
], function (
    brokerstore_standard_page_tpl,
    Backbone,
    BrokerStoreei1Model,
    jQuery
) {
    'use strict';

    return Backbone.View.extend({
        template: brokerstore_standard_page_tpl,

        initialize: function (options) {
            this.brokerId = options.routerArguments && options.routerArguments[0];
            this.model = new BrokerStoreei1Model();
            this.vendorName = '';
            this.errorMessage = '';
            this.validVendor = false;

            if (this.brokerId) {
                this.validateVendor(this.brokerId);
            } else {
                this.errorMessage = 'Invalid vendor ID.';
                this.render();
            }
        },
        validateVendor: function (internalId) {
            var self = this;

            this.model.fetch({
                data: { internalid: internalId }
            }).done(function (response) {
                if (response && response.success) {
                    self.validVendor = true;
                    self.vendorName = response.vendorname;
                    sessionStorage.setItem('broker_vendor_id', response.internalid);
                    // console.log(sessionStorage.getItem('broker_vendor_id'))
                    self.render();
                } else {
                    // Redirect to default 404 page
                    Backbone.history.navigate('page-not-found', { trigger: true });
                }
            }).fail(function (err) {
                    //Redirect to default 404 page
                Backbone.history.navigate('page-not-found', { trigger: true });
            });
        },
        getContext: function () {
            return {
                brokerId: this.brokerId,
                vendorName: this.vendorName,
                errorMessage: this.errorMessage,
                validVendor: this.validVendor
            };
        }
    });
});
