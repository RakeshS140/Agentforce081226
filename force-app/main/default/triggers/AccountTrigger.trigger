trigger AccountTrigger on Account (After Update) {
	AccountRevinue.shareEqlToOpp(trigger.NewMap);
}