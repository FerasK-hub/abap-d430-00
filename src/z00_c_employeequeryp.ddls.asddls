@AbapCatalog.viewEnhancementCategory: [#PROJECTION_LIST]
@AbapCatalog.extensibility.dataSources: [ 'Employee' ]
@AbapCatalog.extensibility.elementSuffix: 'ZEM'

@AccessControl.authorizationCheck: #NOT_ALLOWED
@EndUserText.label: 'Pathausdrücke Übung 12'
@Metadata.ignorePropagatedAnnotations: true
define view entity Z00_C_EMPLOYEEQUERYP
  with parameters
   @EndUserText.label: 'Zielwährung'
   p_target_curr : /dmo/currency_code,
   @Environment.systemField: #USER_DATE
   @EndUserText.label: 'Datum der Bewertung'
   p_date : abap.dats
  
  as select from Z00_R_Employee as Employee
//  as select from $parameters.table
{
  key EmployeeId,
      FirstName,
      LastName,
      DepartmentId,
      _Department.Description                      as DepartmentDescription,

        --concat_with_space( arg1, arg2, space_cnt )
        
        @EndUserText.label: 'Assistant Name'
        concat_with_space( _Department._Assistant.FirstName, _Department._Assistant.LastName, 1 ) as AssistantName ,

//      _Department._Assistant.LastName              as AssistantName,

      @EndUserText.label: 'Employee Role'
      @EndUserText.quickInfo: 'Employee Role Details'
      case EmployeeId when _Department.HeadId then 'H'
                      when _Department.AssistantId then 'A'
      else ' '
      end                                          as EmployeeRole,

      @Semantics.amount.currencyCode: 'CurrencyCode'
      AnnualSalary,


      @EndUserText.label: 'MonthlySalary'
      @EndUserText.quickInfo:'MonthlySalary Details'
      @Semantics.amount.currencyCode: 'CurrencyCode'
      cast( ( cast( AnnualSalary as abap.fltp  )    / 12.0 )  as abap.curr( 15, 2 )   ) as MonthlySalary,
      CurrencyCode, 


              --currency_conversion( amount => amount, 
              --            source_currency => source_currency, 
              --            target_currency => target_currency, 
              --         exchange_rate_date => exchange_rate_date )




      @Semantics.amount.currencyCode: 'CurrencyCodeTarget'
      currency_conversion( amount => AnnualSalary, 
                  source_currency => CurrencyCode, 
                  target_currency => $projection.CurrencyCodeTarget, 
//                  target_currency => $parameters.p_target_curr, 
               exchange_rate_date => $parameters.p_date, 
                  error_handling  => 'SET_TO_NULL' ) as AnnualSalaryConverted,


      

      @EndUserText.label: 'Monthly Salary Converted'
      @EndUserText.quickInfo:'MonthlySalary Details Converted'
      @Semantics.amount.currencyCode: 'CurrencyCodeTarget'
      cast( ( cast( $projection.AnnualSalaryConverted as abap.fltp  )    / 12.0 )  as abap.curr( 15, 2 )   ) as MonthlySalaryConverted,
       

//      cast( 'USD'  as  /dmo/currency_code ) as CurrencyCodeUSD,  
        $parameters.p_target_curr as CurrencyCodeTarget,

      --dats_days_between( date1, date2 )
      --division( arg1, arg2, dec )
      @EndUserText.label: 'Company Affiliation'
      division( dats_days_between( EntryDate, $parameters.p_date ), 365, 1 ) as CompanyAffiliation,
      


      /* Associations */
      _Department
}
