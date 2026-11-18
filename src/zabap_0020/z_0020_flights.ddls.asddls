@AbapCatalog.viewEnhancementCategory: [#NONE] 

@AccessControl.authorizationCheck: #NOT_REQUIRED 

@EndUserText.label: 'Flights with Price in USD' 

@Metadata.ignorePropagatedAnnotations: true 

define view entity Z_0020_FLIGHTS as select from /DMO/I_Flight 

{ 

      key AirlineID, 

      key ConnectionID, 

      key FlightDate, 

 

      @EndUserText.label: 'Currency (USD)' 

      cast( 'USD' as abap.cuky ) as USDCurrencyCode, 

 

      @EndUserText.label: 'Price in USD' 

      @Semantics.amount.currencyCode: 'USDCurrencyCode' 

      currency_conversion( 

          amount             => Price, 

          source_currency    => CurrencyCode, 

          target_currency    => $projection.USDCurrencyCode, 

          exchange_rate_date => $session.system_date 

      ) as PriceUSD 

}
