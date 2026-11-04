@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Use of ''to many'' associations'
@Metadata.ignorePropagatedAnnotations: true
define view entity ZCL_I_Connection_R_20
  as select from /DMO/I_Connection_R

{
  key AirlineID,
  key ConnectionID,

      //        _Flight.OccupiedSeats
      sum(_Flight.OccupiedSeats) as TotalOccupiedSeats

}
where
      AirlineID    = 'LH'   // Only one connection
  and ConnectionID = '0400' // fulfills this condition

group by
  AirlineID,
  ConnectionID
