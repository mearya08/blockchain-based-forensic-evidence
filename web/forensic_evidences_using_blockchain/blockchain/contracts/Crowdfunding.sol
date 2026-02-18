pragma solidity ^0.8.12;

contract Crowdfunding{

struct evidence{
         uint lid;
	 
	     string title;
	     string description;
	     string filename;
	     string date_entry;
         string caseid;
         string time;
         string place;
         string blk_id;
  }
evidence[] allevid;

function addEvidence(uint lida,string memory titlea,string memory  descriptiona,string memory  filenamea,string memory  date_entrya,string memory  caseida,string memory  timea,string memory  placea,string memory  blk_ida)
public{
	evidence memory e = evidence   (lida,titlea,descriptiona,filenamea,date_entrya,caseida,timea,placea,blk_ida);
	allevid.push(e);
}
}





