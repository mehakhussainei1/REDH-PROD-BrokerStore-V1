define('BrokerStore.ei1.ReefHealth.Main.View', [
    'PageType.Base.View',
    'brokerstore_reefhealth_main.tpl',
    'jQuery'
], function (
    PageTypeBaseView,
    brokerstore_reefhealth_main_tpl,
    jQuery
) {
    'use strict';

    return PageTypeBaseView.PageTypeBaseView.extend({
        template: brokerstore_reefhealth_main_tpl,

        beforeShowContent: function () {
            var self = this;
            var container = self.options.container;
            var layOut = container.getComponent("Layout");
            sessionStorage.setItem('broker', 'reef');
            
            var deferred = jQuery.Deferred();
            var ageRange = "18-44";
            var coverage = "EE";

            fetchItemDetails()
                .then(function (itemsData) {
                    self.itemsData = itemsData;
                    self.itemsDatarender(ageRange, coverage, false);
                    deferred.resolve();

                })
                .catch(function (error) {
                    console.error('Error fetching item details:', error);
                    self.itemsData = [];
                    deferred.resolve();
                });

            return deferred;

            function fetchItemDetails() {
                var apiUrl = '/api/items?fieldset=details&page=1&limit=100';
                return fetch(apiUrl)
                    .then(function (response) {
                        if (!response.ok) {
                            throw new Error('Network response was not ok');
                        }
                        return response.json();
                    });
            }
        },

        getEvents: function () {
            return {
                'change #ageRangeSelect': 'getdetails',
                'change #coverageSelect': 'getdetails',
            };
        },

        getdetails: function () {
            var ageRange = jQuery('#ageRangeSelect').val();
            var coverage = jQuery('#coverageSelect').val();
            this.itemsDatarender(ageRange, coverage, true);
        },    

        itemsDatarender: function (ageRange, coverage, flag) {
            if (ageRange && coverage) {
                var allItems = this.itemsData.items;
        
                var matchedItems = allItems.filter(function (item) {
                    return item.custitem_ei1_age_band === ageRange && 
                    item.custitem_ei1_fam_tier_comp_code === coverage &&
                    item.custitem_ei1_broker === "Reef Health";
                });
        
                this.matchedItems = matchedItems;  
                matchedItems.sort(function (a, b) {
                    return parseInt(a.pricelevel5) - parseInt(b.pricelevel5);
                });
                
                if (flag === true) {
                    for (var i = 0; i < matchedItems.length; i++) {
                        $( "#itemname-" + i ).html(matchedItems[i].storedisplayname2);
                        $( "#price-" + i ).html(matchedItems[i].pricelevel5_formatted);
                        $( "#description-" + i ).html(matchedItems[i].storedetaileddescription);
                    }
                } 
            } else {
                console.warn('Both age range and coverage must be selected.');
            } 
        }, 

        getContext: function () {
            return {
                matchedItems: this.matchedItems
            };
        }
    });
});

