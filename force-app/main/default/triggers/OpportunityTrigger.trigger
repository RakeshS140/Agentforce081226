trigger OpportunityTrigger on Opportunity (After insert, After Delete) {
    if((Trigger.isAfter && Trigger.isInsert)){
        OpportunityAmount.shareEqlToOpp(Trigger.new);
    }
    if(Trigger.isAfter && Trigger.isDelete){
        OpportunityAmount.shareEqlToOpp(Trigger.Old);
    }
	
}