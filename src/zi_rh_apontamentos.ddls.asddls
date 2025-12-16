@AbapCatalog.sqlViewName: 'ZIRHHORAS'
@AbapCatalog.compiler.compareFilter: true
@AbapCatalog.preserveKey: true
@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Carrega dados para apontamento de horas'
@Metadata.ignorePropagatedAnnotations: true
define view ZI_RH_APONTAMENTOS
  as select from zrh_tb_horas_pro     as h
   association [1..1] to zrh_tb_empregado as _e on $projection.Id = _e.id
{
      @UI.lineItem: [{ position: 10, label: 'ID do funcionário' }]
      @UI.selectionField: [{ position: 10 }]
      @UI.identification: [{ position: 10 }]
      @Consumption.valueHelpDefinition: [{ entity: { name: 'ZRH_VH_IDS', element: 'Id' } }]
  key h.id                  as Id,

      @UI.lineItem: [{ position: 20, label: 'Data do apontamento' }]
      @UI.identification: [{ position: 20 }]
      @UI.selectionField: [{ position: 20 }]
  key data                  as Data,
  
      @UI.lineItem: [{ position: 30, label: 'Tipo de Hora' }]
      @UI.identification: [{ position: 30 }]
      @UI.selectionField: [{ position: 30 }]
  key tipo_hora                  as TipoHora,
  

      @UI.lineItem: [{ position: 40, label: 'Nome completo' }]
      @UI.identification: [{ position: 40 }]
      _e.nome_completo       as NomeCompleto,

      @UI.lineItem: [{ position: 50, label: 'Hora de entrada(AM)'}]
      @UI.identification: [{ position: 50 }]
      h.hora_entrada        as HoraEntrada,

      @UI.lineItem: [{ position: 60, label: 'Hora de saída(AM)'}]
      @UI.identification: [{ position: 60 }]
      h.hora_saida          as HoraSaida,

      @UI.lineItem: [{ position: 70, label: 'Hora de entrada(PM)' }]
      @UI.identification: [{ position: 70 }]
      h.hora_entrada_almoco as HoraEntradaAlmoco,

      @UI.lineItem: [{ position: 80, label: 'Hora de saída(PM)' }]
      @UI.identification: [{ position: 80 }]
      h.hora_saida_almoco   as HoraSaidaAlmoco,
      @UI.lineItem: [{ position: 90 }]
      @EndUserText.label: 'TH.N Dia'
      @UI.identification: [{ position: 90 }]
      abs(
      division(

      // Calculo de Horas da Entrada e Saida por Minuto Fora Almoço - Inicio
      (


      ( cast(cast(substring(h.hora_saida,1,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))  * 60 )  -

      ( cast(cast(substring(h.hora_entrada,1,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))  * 60 )



      +



      ( cast(cast(substring(h.hora_saida,3,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))    ) -

      ( cast(cast(substring(h.hora_entrada,3,2) as abap.numc( 2 )) as abap.dec( 15, 0 )) )



      )
      // Calculo de Horas da Entrada e Saida por Minuto Fora Almoço - Fim


      -

      // Calculo de Horas da Entrada e Saida do Almoço - Inicio
      (


      ( cast(cast(substring(h.hora_saida_almoco,1,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))  * 60 )  -

      ( cast(cast(substring(h.hora_entrada_almoco,1,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))  * 60 )



      +



      ( cast(cast(substring(h.hora_saida_almoco,3,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))   ) -

      ( cast(cast(substring(h.hora_entrada_almoco,3,2) as abap.numc( 2 )) as abap.dec( 15, 0 ))  )



      )
      // Calculo de Horas da Entrada e Saida do Almoço - Inicio




      , 60 , 2))            as HorasTotais,
      
      h.observacoes as Observacoes,     
      
      
      /*Association*/
      _e
}
