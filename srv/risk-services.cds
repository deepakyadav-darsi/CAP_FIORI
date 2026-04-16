using { riskmanagement1 as rm } from '../db/schema';

@path: 'service/risk'
service RiskService {

  // -----------------------------------------------------
  // Risks – projection with criticality from prio_code
  // -----------------------------------------------------
  entity Risks as projection on rm.Risks {
    *,
    case
      when prio_code = 'H' then 3
      when prio_code = 'M' then 2
      when prio_code = 'L' then 1
      else 0
    end as statusCriticality : Integer
  };
  annotate Risks with @odata.draft.enabled;


  // -----------------------------------------------------
  // Mitigations – simple projection
  // -----------------------------------------------------
  entity Mitigations as projection on rm.Mitigations;
  annotate Mitigations with @odata.draft.enabled;


  // -----------------------------------------------------
  // Priority – projection with criticality from code
  // -----------------------------------------------------
  entity Priority as projection on rm.Priority {
    *,
    case
      when code = 'H' then 3
      when code = 'M' then 2
      when code = 'L' then 1
      else 0
    end as statusCriticality : Integer
  };
  annotate Priority with @odata.draft.enabled;


  // -----------------------------------------------------
  // Prioritytext – projection with criticality from code
  // -----------------------------------------------------
  entity Prioritytext as projection on rm.Prioritytext {
    *,
    case
      when code = 'H' then 3
      when code = 'M' then 2
      when code = 'L' then 1
      else 0
    end as statusCriticality : Integer
  };
  annotate Prioritytext with @odata.draft.enabled;

}
