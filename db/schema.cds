namespace riskmanagement1;

using { managed } from '@sap/cds/common';

entity Risks : managed {
    key ID : UUID @(Core.Computed : true);
    title : String(100);
    owner : String;
    prio_code   : String(5);
    descr : String;
    miti  : Association to Mitigations;
    impact : Integer;
    //bp : Association to BusinessPartners;   // used later in the course
    criticality : Integer;
}

entity Mitigations : managed {
    key ID : UUID @(Core.Computed : true);
    descr : String;
    owner : String;
    timeline : String;
    risks : Association to many Risks
            on risks.miti = $self;
}

entity Priority {
  key code : String(5);
  descr    : String;
}

entity Prioritytext {
  key locale : String(5);
  key code   : String(5);
  name       : String;
  descr      : String;
}