@AbapCatalog.viewEnhancementCategory: [#NONE]
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Demo Abbildung 121'
@Metadata.ignorePropagatedAnnotations: true
define view entity z00_c_filter_121 as select from I_Currency
{
    key Currency,
    CurrencyISOCode,
    _Text[    Language = 'E' ].CurrencyName as CurrencyNameEN,
    _Text[1:  Language = 'D' ].CurrencyName as CurrencyNameDE
}
