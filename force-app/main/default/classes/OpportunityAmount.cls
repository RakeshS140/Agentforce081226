public class OpportunityAmount {
    public static void shareEqlToOpp(List<Opportunity> oppList){
        Set<Id> accIds = new Set<Id>();
        for(Opportunity op: oppList){
            accIds.add(op.AccountId);
        }
		Map<Id, Integer> accIdVsInt = New Map<Id, Integer>();
		List<Account> accList = [SELECT Id, AnnualRevenue, (SELECT Id,AccountId,Amount FROM Opportunities) FROM Account WHERE Id IN :accIds];
        List<Opportunity> OpList = new List<Opportunity>();
		for(Account ac : accList){
			accIdVsInt.put(ac.id, ac.Opportunities.size());
            for(Opportunity op: ac.Opportunities){
				OpList.add(op);                
            }
        }
        Map<Id,Account> accMap = new Map<id, Account>([SELECT Id, AnnualRevenue FROM Account WHERE Id IN :accList]);
		List<Opportunity> OpToUpdate = New List<Opportunity>();
       for(Opportunity op :OpList){
            account acc = accMap.get(op.AccountId);
              if(acc.AnnualRevenue!= null && accIdVsInt.get(op.AccountId) != null){
                op.Amount = acc.AnnualRevenue/accIdVsInt.get(op.AccountId);
            }else if(acc.AnnualRevenue == null){
                op.Amount = null;
            }
			OpToUpdate.add(op);
        }
        Update OpToUpdate;
    }
}