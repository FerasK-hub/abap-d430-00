extend view entity Z00_C_EMPLOYEEQUERYP with 
  association [1..1] to I_Country as _ZZCountryZEM
    on $projection.ZZcountryZEM = _ZZCountryZEM.Country
{
   
   Employee.ZZcountryZEM as ZZcountryZEM,
   Employee.ZZtitleZEM as ZZtitleZEM,
   concat_with_space( Employee.FirstName, Employee.LastName, 1 )  as ZZFullNameZEM,
   _ZZCountryZEM.IsEuropeanUnionMember as ZZEUBasedZEM,
   _ZZCountryZEM

}
