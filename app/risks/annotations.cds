using RiskService from '../../srv/risk-services';


// -----------------------------------------------------
// Risks – List Report Page
// -----------------------------------------------------
annotate RiskService.Risks with @(UI : {

  HeaderInfo : {
    TypeName : 'Risk',
    TypeNamePlural : 'Risks',
    Title : { $Type : 'UI.DataField', Value : title },
    Description : { $Type : 'UI.DataField', Value : descr }
  },

  SelectionFields : [ prio_code ],

  Identification : [
    { Value : title }
  ],

  LineItem : [
    { Value : title },
    { Value : miti_ID },
    { Value : owner },
    {
      Value : prio_code,
      Criticality : statusCriticality
    },
    {
      Value : impact,
      
    }
  ]
});


// -----------------------------------------------------
// Risks – Object Page
// -----------------------------------------------------
annotate RiskService.Risks with @(UI : {

  Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Main',
      Target : '@UI.FieldGroup#Main'
    }
  ],

  FieldGroup #Main : {
    Data : [
      { Value : miti_ID },
      { Value : owner },
      {
        Value : prio_code,
        Criticality : statusCriticality,
        CriticalityRepresentation : #WithIcon
      },
      {
        Value : impact,
        
      }
    ]
  }
});


// -----------------------------------------------------
// Mitigations – List Report & Object Page
// -----------------------------------------------------
annotate RiskService.Mitigations with @(UI : {

  HeaderInfo : {
    TypeName : 'Mitigation',
    TypeNamePlural : 'Mitigations',
    Title : { $Type : 'UI.DataField', Value : descr }
  },

  Identification : [
    { Value : descr }
  ],

  LineItem : [
    { Value : descr },
    { Value : owner },
    { Value : timeline }
  ],

  Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Main',
      Target : '@UI.FieldGroup#Main'
    }
  ],

  FieldGroup #Main : {
    Data : [
      { Value : descr },
      { Value : owner },
      { Value : timeline }
    ]
  }
});


// -----------------------------------------------------
// Priorities – List Report & Object Page (with colour)
// -----------------------------------------------------
annotate RiskService.Priority with @(UI : {

  HeaderInfo : {
    TypeName : 'Priority',
    TypeNamePlural : 'Priorities',
    Title : { $Type : 'UI.DataField', Value : descr }
  },

  Identification : [
    { Value : code }
  ],

  LineItem : [
    {
      Value : code,
      Criticality : statusCriticality
    },
    { Value : descr }
  ],

  Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Main',
      Target : '@UI.FieldGroup#Main'
    }
  ],

  FieldGroup #Main : {
    Data : [
      {
        Value : code,
        Criticality : statusCriticality,
        CriticalityRepresentation : #WithIcon
      },
      { Value : descr }
    ]
  }
});


// -----------------------------------------------------
// PriorityTexts – List Report & Object Page (with colour)
// -----------------------------------------------------
annotate RiskService.Prioritytext with @(UI : {

  HeaderInfo : {
    TypeName : 'Priority Text',
    TypeNamePlural : 'Priority Texts',
    Title : { $Type : 'UI.DataField', Value : name }
  },

  Identification : [
    { Value : locale },
    { Value : code }
  ],

  LineItem : [
    { Value : locale },
    {
      Value : code,
      Criticality : statusCriticality
    },
    { Value : name },
    { Value : descr }
  ],

  Facets : [
    {
      $Type  : 'UI.ReferenceFacet',
      Label  : 'Main',
      Target : '@UI.FieldGroup#Main'
    }
  ],

  FieldGroup #Main : {
    Data : [
      { Value : locale },
      {
        Value : code,
        Criticality : statusCriticality,
        CriticalityRepresentation : #WithIcon
      },
      { Value : name },
      { Value : descr }
    ]
  }
});