// /**
//  * @NApiVersion 2.x
//  * @NModuleScope TargetAccount
//  */
// define(['N/search', 'N/record'], function (search, record) {
//     'use strict';

//     var BrokerStoreei1ReefHealthModel = {
//         get: function (request) {
//             try {
//                 var internalId = request.parameters.internalid;
//                 if (!internalId) {
//                     return { success: false, code: 'MISSING_ID', message: 'Missing vendor internalid parameter' };
//                 }

//                 var vendor;
//                 try {
//                     vendor = record.load({
//                         type: record.Type.VENDOR,
//                         id: internalId
//                     });
//                 } catch (e) {
//                     return { success: false, code: 'NOT_FOUND', message: 'Vendor does not exist.' };
//                 }

//                 var vendorName = vendor.getValue({ fieldId: 'entityid' });
//                 var isStoreVendor = vendor.getValue({ fieldId: 'custentity_has_broker' });

//                 if (!isStoreVendor) {
//                     return {
//                         success: false,
//                         code: 'NOT_VALID',
//                         message: 'Vendor is not a valid broker.'
//                     };
//                 }

//                 return {
//                     success: true,
//                     code: 'OK',
//                     internalid: internalId,
//                     vendorname: vendorName,
//                     isStoreVendor: isStoreVendor
//                 };

//             } catch (e) {
//                 log.error('Error in BrokerStoreei1Model.get', e);
//                 return { success: false, code: 'ERROR', message: e.message };
//             }
//         }
//     };

//     return BrokerStoreei1ReefHealthModel;
// });


/**
 * @NApiVersion 2.x
 * @NModuleScope TargetAccount
 */
define(['N/search'], function (search) {
    'use strict';

    var BrokerStoreei1Model = {
        get: function (request) {
            try {
                var internalId = request.parameters.internalid;

                if (!internalId) {
                    return {
                        success: false,
                        message: 'Missing vendor internalid parameter'
                    };
                }

                // Lookup vendor
                var vendorLookup = search.lookupFields({
                    type: 'vendor',
                    id: internalId,
                    columns: ['entityid', 'custentity_has_broker']
                });

                // Vendor not found
                if (!vendorLookup || !vendorLookup.entityid) {
                    return {
                        success: false,
                        message: 'Vendor not found'
                    };
                }

                // keep isstore
                var isStoreVendor = vendorLookup.custentity_has_broker === true ||
                                    vendorLookup.custentity_has_broker === 'T';

                if (!isStoreVendor) {
                    return {
                        success: false,
                        code: 'NOT_VALID',
                        message: 'Vendor is not a valid broker.'
                    };
                }

                return {
                    success: true,
                    internalid: internalId,
                    vendorname: vendorLookup.entityid,
                    isStoreVendor : isStoreVendor   
                };

            } catch (e) {
                log.error('Error in BrokerStoreei1Model.get', e);
                return {
                    success: false,
                    message: e.message
                };
            }
        }
    };

    return BrokerStoreei1Model;
});
