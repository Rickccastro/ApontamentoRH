@AbapCatalog.sqlViewName: 'ZCPRHHORAS'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Composite view para apontamento de horas'
@Metadata.ignorePropagatedAnnotations: true
define view ZCP_RH_APONTAMENTOS as select from ZI_RH_APONTAMENTOS
{
    key Id,
    key Data,
    key TipoHora,
    @EndUserText.label: 'Ano/Mês'
    concat ( substring (Data,1,4), substring (Data,5,2) ) as YearMonth,
    NomeCompleto,
    HorasTotais,    
      /* Horas Normais */
  @EndUserText.label: 'Horas Normais'
  @UI.lineItem: [{ position: 100 }]
  sum(
    case
      when TipoHora = 'N'
      then HorasTotais
      else 0
    end
  ) as HorasNormais,

  /* Horas Extras */
  @EndUserText.label: 'Horas Extras'
  @UI.lineItem: [{ position: 110 }]
  sum(
    case
      when TipoHora = 'E'
      then HorasTotais
      else 0
    end
  ) as HorasExtras,
  
  Observacoes,
  _e
}

group by
  Id,
  Data,
  TipoHora,
  NomeCompleto,
  HorasTotais,
  Observacoes

  
  
  

