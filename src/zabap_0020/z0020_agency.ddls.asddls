@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Agencies'
define view entity Z0020_AGENCY
  as select from /dmo/agency
{
  key agency_id    as agency_id,
      name         as name,
      city         as city,
      country_code as country_code
}
