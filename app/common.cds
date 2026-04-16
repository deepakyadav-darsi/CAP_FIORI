using riskmanagement1 as rm from '../db/schema';

// Annotate Risk elements
annotate rm.Risks with {
  ID     @title : 'Risk';
  title  @title : 'Title';
  owner  @title : 'Owner';
  prio_code @title : 'Priority';
  descr  @title : 'Description';
  miti   @title : 'Mitigation';
  impact @title : 'Impact';
}

// Annotate Mitigation elements
annotate rm.Mitigations with {
  ID @( UI.Hidden, Common : { Text : descr } );
  owner @title : 'Owner';
  descr @title : 'Description';
}

// Annotate Priority elements
annotate rm.Priorities with {
  code  @title : 'Priority';
  descr @title : 'Description';
}

// Annotate PriorityText elements
annotate rm.PriorityTexts with {
  locale @title : 'Locale';
  code   @title : 'Priority';
  name   @title : 'Name';
  descr  @title : 'Description';
}

// Show mitigation text instead of ID and provide value help
annotate rm.Risks with {
  miti @(Common : {
    Text : miti.descr,
    TextArrangement : #TextOnly,
    ValueList : {
      Label : 'Mitigations',
      CollectionPath : 'Mitigations',
      Parameters : [
        {
          $Type : 'Common.ValueListParameterInOut',
          LocalDataProperty : miti_ID,
          ValueListProperty : 'ID'
        },
        {
          $Type : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty : 'descr'
        }
      ]
    }
  });
}

// Priority value help
annotate rm.Risks with {
  prio_code @(Common : {
    Text : prio_code,
    TextArrangement : #TextOnly,
    ValueList : {
      Label : 'Priority',
      CollectionPath : 'Priorities',
      Parameters : [
        {
          $Type : 'Common.ValueListParameterInOut',
          LocalDataProperty : prio_code,
          ValueListProperty : 'code'
        },
        {
          $Type : 'Common.ValueListParameterDisplayOnly',
          ValueListProperty : 'descr'
        }
      ]
    }
  });
}