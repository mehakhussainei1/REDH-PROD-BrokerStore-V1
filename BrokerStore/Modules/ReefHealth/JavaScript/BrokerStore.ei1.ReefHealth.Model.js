define('BrokerStore.ei1.ReefHealth.Model',
[
    'SCModel',
    'Utils'
],
function
(
    SCModelModule,
    Utils
) {
    'use strict';

    var SCModel = SCModelModule.SCModel;
 
    function BrokerStoreei1Model () {
        SCModel.call(this);
 
        this.urlRoot = function urlRoot () {
            return Utils.getAbsoluteUrl(
                getExtensionAssetsPath(
                    "Modules/ReefHealth/SuiteScript2/BrokerStore.ei1.ReefHealth.Service.ss"
                ), true
            )
        }
    }
 
    BrokerStoreei1Model.prototype = Object.create(SCModel.prototype);
    BrokerStoreei1Model.prototype.constructor = BrokerStoreei1Model;
 
    return BrokerStoreei1Model
})
