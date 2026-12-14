public class AccountRevinue {
    //Annual Revenue from the account has to be equally distributed among all the Opps   
    //Testing GIT Update
    public static void shareEqlToOpp(Map<Id,Account> accMap){
        List<Opportunity> oppList = [SELECT Id, AccountId, Amount FROM Opportunity 
                                     WHERE AccountId IN: accMap.KeySet()];
        Map<Id, List<Opportunity>> accIdVsOpp = new Map<Id, List<Opportunity>>();
        
        for(Opportunity op :oppList){
            if(!accIdVsOpp.containsKey(op.AccountId)){
                accIdVsOpp.put(op.AccountId, new List<Opportunity>());
            }
            accIdVsOpp.get(op.AccountId).add(op);
        }
        
        List<Opportunity> oppToUpdate = New List<Opportunity>();
        for(Opportunity op: oppList){
            account acc = accMap.get(op.AccountId);
            if(acc.AnnualRevenue != null && !accIdVsOpp.get(op.AccountId).isEmpty()){
                Decimal amountValue = acc.AnnualRevenue/accIdVsOpp.get(op.AccountId).size();
                op.Amount = amountValue;
            }else if(acc.AnnualRevenue == null){
                op.Amount = null;
            }
            oppToUpdate.add(op);
        }
        if(!oppToUpdate.isEmpty()){
            Update oppToUpdate;           
        } 
    } 
}