<%Option Explicit%>
	<HEAD>

			<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
			<meta name="generator" content="Adobe GoLive 4">
			<title>MAX Database</title>
			<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">

			<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim objRS4
					Dim objRSmax
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim objCmd4
					Dim oConn
					Dim iDate
					Dim i
					Dim jDate
					Dim iblank
					Dim ioption
					Dim iAdd
					Dim previousValue
					Dim strValues
					Dim strSQL
					Dim strSQL1
					Dim objParm
					Dim objParm1
					Dim objParm2
					Dim adCmdText
					Dim blnCriticalError
					Dim blnFirstParameter
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function


					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					%>


	<SCRIPT LANGUAGE="JavaScript">
// The following functions were written by Tom Wittbrodt
// Copyright (c) 1998, 1999 Tom Wittbrodt
// License is granted if and only if this entire
// copyright notice is included.
function validate_date(date_field, desc) {
        if (!date_field.value)
                return true;
        var in_date = stripCharString(date_field.value," ");
        in_date = in_date.toUpperCase();
        var date_is_bad = 0;
        if (!allowInString(in_date,"/0123456789T+-"))
                date_is_bad = 1; // invalid characters in date
        if (!date_is_bad) {
                var has_rdi = 0;
                if (in_date.indexOf("T") >= 0){
                        has_rdi = 1;
                }
                if (!date_is_bad && has_rdi && (in_date.indexOf("T") != 0)) {
                        date_is_bad = 2; // relative date index character is not in first position
                }
                if (!date_is_bad && has_rdi && (in_date.length == 1)) {
                        var d = new Date();
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0; // date doesn't have rdi char anymore (will also cause failure of add'l rdi checks, which is a good thing)
                }
                if (!date_is_bad && has_rdi && (in_date.length > 1) && !(in_date.charAt(1) == "+" || in_date.charAt(1) == "-")) {
                        date_is_bad = 3; // length of rdi string is greater than 1 but second char is not "+" or "-"
                }
                if (!date_is_bad && has_rdi && isNaN(parseInt(in_date.substring(2,in_date.length),10))) {
                        date_is_bad = 4; // rdi value is not a number
                }
                if (!date_is_bad && has_rdi && (parseInt(in_date.substring(2,in_date.length),10) < 0)) {
                        date_is_bad = 5; // rdi value is not a positive integer
                }
                if (!date_is_bad && has_rdi) {
                        var d = new Date();
                        ms = d.getTime();
                        offset = parseInt(in_date.substring(2,in_date.length),10);
                        if(in_date.charAt(1) == "+") {
                                ms += (86400000 * offset);
                        } else {
                                ms -= (86400000 * offset);
                        }
                        d.setTime(ms);
						var return_month = parseInt(d.getMonth() + 1).toString();
						return_month = (return_month.length==1 ? "0" : "") + return_month;
						var return_date =  parseInt(d.getDate()).toString();
						return_date = (return_date.length==1 ? "0" : "") + return_date;
				        in_date = return_month + "/" + return_date + "/" + get_full_year(d);
                        has_rdi = 0;
                }
        }
        if (!date_is_bad) {
                var date_pieces = new Array();
                date_pieces = in_date.split("/");
                if (date_pieces.length == 2) {
                        var d = new Date();
                        in_date = in_date + "/" + get_full_year(d);
                        date_pieces = in_date.split("/");
                }
                if (date_pieces.length != 3 || parseInt(date_pieces[0],10) < 1 || parseInt(date_pieces[0],10) > 12
                                || parseInt(date_pieces[1],10) < 1 || parseInt(date_pieces[1],10) > 31
                                || (date_pieces[2].length != 2 && date_pieces[2].length != 4)) {
                        date_is_bad = 6;  // date is not in format of m[m]/d[d]/yy[yy]
                }
        }
        if (date_is_bad) {
                alert(desc + " must be in the format of mm/dd/yy, mm/dd/yyyy, t, t+n or t-n.");
                date_field.focus();
                return (false);
        }

        var ms = Date.parse(in_date);
        var d = new Date();
        d.setTime(ms);
		var return_date = d.toLocaleString();
		var return_month = parseInt(d.getMonth() + 1).toString();
		return_month = (return_month.length==1 ? "0" : "") + return_month;
		var return_date =  parseInt(d.getDate()).toString();
		return_date = (return_date.length==1 ? "0" : "") + return_date;
        return_date = return_month + "/" + return_date + "/" + get_full_year(d);
        date_field.value = return_date;
        return true;
}       // normalize the year to yyyy
function get_full_year(d) {
		var y = ""
		if (d.getFullYear() != null)
		{
			y = d.getFullYear();
			if (y < 1970) y+= 100;
		} else
		{
	        y = d.getYear();
	        if (y > 69  && y < 100) y += 1900;
	        if (y < 1000) y += 2000;
		}
        return y;
}
// The following functions were written by Gordon McComb
// More information can be found here: http://www.javaworld.com/javaworld/jw-02-1997/jw-02-javascript.html
function stripCharString (InString, CharString)  {
        var OutString="";
   for (var Count=0; Count < InString.length; Count++)  {
        var TempChar=InString.substring (Count, Count+1);
      var Strip = false;
      for (var Countx = 0; Countx < CharString.length; Countx++) {
        var StripThis = CharString.substring(Countx, Countx+1)
         if (TempChar == StripThis) {
                Strip = true;
            break;
         }
      }
      if (!Strip)
        OutString=OutString+TempChar;
   }
        return (OutString);
}
function allowInString (InString, RefString)  {
        if(InString.length==0) return (false);
        for (var Count=0; Count < InString.length; Count++)  {
        var TempChar= InString.substring (Count, Count+1);
      if (RefString.indexOf (TempChar, 0)==-1)
        return (false);
   }
   return (true);
}

// End script hiding -->



	</SCRIPT>


	<SCRIPT LANGUAGE="JavaScript">
<!--
v=false;
//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript1.1">
<!--
if (typeof(Option)+"" != "undefined") v=true;
//-->
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript">
if(v){a=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	a[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	a[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Surgical drainage","Surgical drainage");
O("Percutaneous drainage","Percutaneous drainage");
O("Other","Other");

newCat();
O("Surgical drainage","Surgical drainage");
O("Percutaneous drainage","Percutaneous drainage");
O("Other","Other");

newCat();
O("Surgical drainage","Surgical drainage");
O("Percutaneous drainage","Percutaneous drainage");
O("Other","Other");

newCat();
O("Surgical drainage","Surgical drainage");
O("Percutaneous drainage","Percutaneous drainage");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Resection, primary closure","Resection, primary closure");
O("Resection, ostomy","Resection, ostomy");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Resection, primary closure","Resection, primary closure");
O("Resection, ostomy","Resection, ostomy");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Resection and closure","Resection and closure");
O("Other","Other");

newCat();
O("Primary closure","Primary closure");
O("Mesh closure","Mesh closure");
O("Other","Other");

newCat();
O("Percutaneous drainage","Percutaneous drainage");
O("Peritoneal window","Peritoneal window");
O("Sclerosing agent","Sclerosing agent");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Resection","Resection");
O("Multiple debridements","Multiple debridements");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Exploration","Exploration");
O("Other","Other");

newCat();
O("Surgical","Surgical");
O("Radiologic procedure","Radiologic procedure");
O("Other","Other");

newCat();
O("Surgical","Surgical");
O("Radiologic procedure","Radiologic procedure");
O("Other","Other");

newCat();
O("Surgical closure","Surgical closure");
O("Secondary closure","Secondary closure");
O("Other","Other");


newCat();
O("Debridement, packing","Debridement, packing");
O("Debridement, closure","Debridement, closure");
O("Other","Other");

newCat();
O("","");

} // if (v)

function relateGS(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<a[j].length;i++){
			options[i] = new Option(a[j][i].text,a[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){lt=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	lt[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	lt[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("Observation","Observation");
O("Reexploration/Closed abdomen","Reexploration/Closed abdomen");
O("Reexploration/Abdomen left open","Reexploration/Abdomen left open");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Roux-en-y","Roux-en-y");
O("Hepatic resection","Hepatic resection");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");


newCat();
O("","");
O("Normal","Normal");
O("Infection","Infection");
O("Rejection","Rejection");
O("Ischemic","Ischemic");
O("No rejection","No rejection");
O("Virus","Virus");
O("No tissue","No tissue");
O("Chronic changes","Chronic changes");
O("ATN","ATN");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Reexploration","Reexploration");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Hepatic resection","Hepatic resection");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Hepatic resection","Hepatic resection");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Hepatic resection","Hepatic resection");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Reexploration/Drainage","Reexploration/Drainage");
O("Other","Other");

newCat();
O("Observation","Observation");
O("Antibiotic treatment","Antibiotic treatment");
O("Percutaneous drainage","Percutaneous drainage");
O("Surgical drainage","Surgical drainage");
O("Hepatic resection","Hepatic resection");
O("Other","Other");

newCat();
O("","");

} // if (v)

function relateLT(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<lt[j].length;i++){
			options[i] = new Option(lt[j][i].text,lt[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){kt=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	kt[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	kt[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Surgical revision","Surgical revision");
O("Bladder drainage","Bladder drainage");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("","");
O("Normal","Normal");
O("Infection","Infection");
O("Rejection","Rejection");
O("Ischemic","Ischemic");
O("No rejection","No rejection");
O("Virus","Virus");
O("No tissue","No tissue");
O("Chronic changes","Chronic changes");
O("ATN","ATN");
O("Other","Other");

newCat();
O("Exploration","Exploration");
O("Other","Other");


newCat();
O("Observation","Observation");
O("Surgical drainage","Surgical drainage");
O("Percutaneous drainage","Percutaneous drainage");
O("Other","Other");

newCat();
O("Percutaneous drainage","Percutaneous drainage");
O("Peritoneal window","Peritoneal window");
O("Sclerosing agent","Sclerosing agent");
O("Other","Other");

newCat();
O("Nephrectomy","Nephrectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Nephrectomy","Nephrectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Bladder drainage","Bladder drainage");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Bladder drainage","Bladder drainage");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Surgical revision","Surgical revision");
O("Nephrostomy placed","Nephrostomy placed");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("","");

} // if (v)

function relateKT(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<kt[j].length;i++){
			options[i] = new Option(kt[j][i].text,kt[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){pt=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	pt[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	pt[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");
O("Normal","Normal");
O("Infection","Infection");
O("Rejection","Rejection");
O("Ischemic","Ischemic");
O("No rejection","No rejection");
O("Virus","Virus");
O("No tissue","No tissue");
O("Chronic changes","Chronic changes");
O("ATN","ATN");
O("Other","Other");

newCat();
O("Exploration","Exploration");
O("Other","Other");


newCat();
O("Surgical Revision","Surgical Revision");
O("Bladder Drainage","Bladder Drainage");
O("Pancreatectomy","Pancreatectomy");
O("Other","Other");

newCat();
O("Surgical Revision","Surgical Revision");
O("Pancreatectomy","Pancreatectomy");
O("Other","Other");

newCat();
O("Surgical Revision","Surgical Revision");
O("Bladder Drainage","Bladder Drainage");
O("Pancreatectomy","Pancreatectomy");
O("Other","Other");

newCat();
O("Surgical Revision","Surgical Revision");
O("Pancreatectomy","Pancreatectomy");
O("Other","Other");


newCat();
O("Pancreatectomy","Pancreatectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Pancreatectomy","Pancreatectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Pancreatectomy","Pancreatectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");


newCat();
O("Pancreatectomy","Pancreatectomy");
O("Surgical revision","Surgical revision");
O("Percutaneous Drainage","Percutaneous Drainage");
O("Multiple Debridements","Multiple Debridements");
O("Observation","Observation");
O("Other","Other");

newCat();
O("Pancreatectomy","Pancreatectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");

newCat();
O("Pancreatectomy","Pancreatectomy");
O("Surgical revision","Surgical revision");
O("Thrombolytics","Thrombolytics");
O("Dilatation","Dilatation");
O("Stenting","Stenting");
O("Other","Other");


newCat();
O("","");

} // if (v)

function relatePT(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<pt[j].length;i++){
			options[i] = new Option(pt[j][i].text,pt[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){la=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	la[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	la[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");

newCat();
O("Primary Non-function","Primary Non-function");
O("Hepatic Artery Thrombosis","Hepatic Artery Thrombosis");
O("Vascular thrombosis","Vascular thrombosis");
O("Denovo Hepatitis","Denovo Hepatitis");
O("Hepatitis recurrent","Hepatitis recurrent");
O("Recurrent disease","Recurrent disease");
O("Acute rejection","Acute rejection");
O("Chronic rejection","Chronic rejection");
O("Biliary tract complications","Biliary tract complications");
O("Diffuse Cholangiopathy","Diffuse Cholangiopathy");
O("Infection","Infection");
O("Other","Other");



newCat();
O("Re-transplant","Re-transplant");
O("Observation","Observation");
O("Other","Other");

newCat();
O("HCV","HCV");
O("HBV","HBV");
O("PSC","PSC");
O("PBC","PBC");
O("Auto immune Hepatitis","Auto immune Hepatitis");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Rapamune","Rapamune");
O("Tacrolimus","Tacrolimus");
O("IVIG","IVIG");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Rapamune","Rapamune");
O("Tacrolimus","Tacrolimus");
O("IVIG","IVIG");
O("Other","Other");

newCat();
O("CMV","CMV");
O("Drug toxicity","Drug toxicity");
O("Other","Other");

newCat();
O("","");

} // if (v)

function relateLA(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<la[j].length;i++){
			options[i] = new Option(la[j][i].text,la[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>


<SCRIPT LANGUAGE="JavaScript">
if(v){ia=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	ia[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	ia[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");

newCat();
O("Acute rejection","Acute rejection");
O("Chronic rejection","Chronic rejection");
O("Technical problems","Technical problems");
O("Infection","Infection");
O("Lymphoproliferation disease","Lymphoproliferation disease");
O("Recurrent tumor","Recurrent tumor");
O("Graft vs Host disease","Graft vs Host disease");
O("Ischemia/nec like syndrome","Ischemia/nec like syndrome");
O("Patient Noncompliance","Patient Noncompliance");
O("Other","Other");



newCat();
O("Re-transplant","Re-transplant");
O("Observation","Observation");
O("Other","Other");

newCat();
O("HCV","HCV");
O("HBV","HBV");
O("PSC","PSC");
O("PBC","PBC");
O("Auto immune Hepatitis","Auto immune Hepatitis");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Rapamune","Rapamune");
O("Tacrolimus","Tacrolimus");
O("IVIG","IVIG");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Rapamune","Rapamune");
O("Tacrolimus","Tacrolimus");
O("IVIG","IVIG");
O("Other","Other");

newCat();
O("CMV","CMV");
O("Drug toxicity","Drug toxicity");
O("Other","Other");

newCat();
O("","");

} // if (v)

function relateIA(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<ia[j].length;i++){
			options[i] = new Option(ia[j][i].text,ia[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){ka=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	ka[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	ka[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("","");


newCat();
O("-ENTER PRIMARY CAUSE-","-ENTER PRIMARY CAUSE-");
O("Hyperacute rejection","Hyperacute rejection");
O("Acute rejection","Acute rejection");
O("Primary non-function","Primary non-function");
O("Graft thrombosis","Graft thrombosis");
O("Infection","Infection");
O("Surgical complications","Surgical complications");
O("Urological complications","Urological complications");
O("Recurrent disease","Recurrent disease");
O("Chronic Rejection","Chronic Rejection");
O("BK (Polyoma) Virus","BK (Polyoma) Virus");
O("Other","Other");



newCat();
O("Dialysis","Dialysis");
O("Observation","Observation");
O("Other","Other");

newCat();
O("FSGS","FSGS");
O("IgA","IgA");
O("MPGN 1","MPGN 1");
O("MPGN 2","MPGN 2");
O("Membranous","Membranous");
O("Diabetes","Diabetes");
O("TMA HUS/TTP","TMA HUS/TTP");
O("Oxalosis","Oxalosis");
O("Crescentic GN","Crescentic GN");
O("SLE","SLE");
O("Other","Other");

newCat();
O("Dialysis","Dialysis");
O("Plasmapheresis","Plasmapheresis");
O("Nephrectomy","Nephrectomy");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Irradiation","Irradiation");
O("Plasmapheresis","Plasmapheresis");
O("IVIG","IVIG");
O("Dialysis","Dialysis");
O("Other","Other");

newCat();
O("Plasmapheresis","Plasmapheresis");
O("ATG","ATG");
O("Rituximab","Rituximab");
O("Steroids only","Steroids only");
O("IVIG","IVIG");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Irradiation","Irradiation");
O("Plasmapheresis","Plasmapheresis");
O("IVIG","IVIG");
O("Dialysis","Dialysis");
O("Nephrectomy","Nephrectomy");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Irradiation","Irradiation");
O("Plasmapheresis","Plasmapheresis");
O("IVIG","IVIG");
O("Dialysis","Dialysis");
O("Nephrectomy","Nephrectomy");
O("Other","Other");


newCat();
O("Leflunomide","Leflunomide");
O("Cidofovir","Cidofovir");
O("IVIG","IVIG");
O("Reduction immuno alone","Reduction immuno alone");
O("Quinolone","Quinolone");
O("Other","Other");

newCat();
O("Transplant pyelonephritis","Transplant pyelonephritis");
O("Bladder infection","Bladder infection");
O("Other","Other");

newCat();
O("Reflux","Reflux");
O("Neurogenic bladder","Neurogenic bladder");
O("Other urological abnormalities","Other urological abnormalities");
O("Other","Other");

newCat();
O("calcium nos","calcium nos");
O("oxalate","oxalate");
O("uric acid","uric acid");
O("Other","Other");

newCat();
O("Requiring Treatment","Requiring Treatment");
O("Observation","Observation");
O("Other","Other");

newCat();
O("Requiring Treatment","Requiring Treatment");
O("Observation","Observation");
O("Other","Other");

newCat();
O("","");


} // if (v)

function relateKA(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<ka[j].length;i++){
			options[i] = new Option(ka[j][i].text,ka[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){pa=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	pa[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	pa[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array


newCat();
O("","");


newCat();
O("-ENTER PRIMARY CAUSE-","-ENTER PRIMARY CAUSE-");
O("Graft/Vascular thrombosis","Graft/Vascular thrombosis");
O("Infection","Infection");
O("Bleeding","Bleeding");
O("Anastomotic leak","Anastomotic leak");
O("Primary non-function","Primary non-function");
O("Acute rejection","Acute rejection");
O("Chronic rejection","Chronic rejection");
O("Hyperacute rejection","Hyperacute rejection");
O("Biopsy proven isletitis","Biopsy proven isletitis");
O("Pancreatitis","Pancreatitis");
O("Other","Other");

newCat();
O("Requiring insulin","Requiring insulin");
O("Observation","Observation");
O("Other","Other");

newCat();
O("Requiring insulin","Requiring insulin");
O("TX pancreatectomy","TX pancreatectomy");
O("Other","Other");


newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Irradiation","Irradiation");
O("Plasmapheresis","Plasmapheresis");
O("IVIG","IVIG");
O("Requiring insulin","Requiring insulin");
O("Other","Other");

newCat();
O("Steroids only","Steroids only");
O("OKT3","OKT3");
O("ATG","ATG");
O("Irradiation","Irradiation");
O("Plasmapheresis","Plasmapheresis");
O("IVIG","IVIG");
O("Requiring insulin","Requiring insulin");
O("TX pancreatectomy","TX pancreatectomy");
O("Other","Other");



newCat();
O("Pancreatectomy","Pancreatectomy");
O("Bladder Drainage","Bladder Drainage");
O("Observation","Observation");
O("Requiring insulin","Requiring insulin");
O("Other","Other");

newCat();
O("","");

} // if (v)

function relatePA(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<pa[j].length;i++){
			options[i] = new Option(pa[j][i].text,pa[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){im=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	im[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	im[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array


newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Renal failure","Renal failure");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Renal failure","Renal failure");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Renal failure","Renal failure");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Bone Marrow suppression","Bone Marrow suppression");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Bone Marrow suppression","Bone Marrow suppression");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Bone Marrow suppression","Bone Marrow suppression");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("Toxicity","Toxicity");
O("Inadequate low dose","Inadequate low dose");
O("Bone Marrow suppression","Bone Marrow suppression");
O("Incompatible","Incompatible");
O("Other","Other");

newCat();
O("","");

newCat();
O("","");

} // if (v)

function relateIM(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<im[j].length;i++){
			options[i] = new Option(im[j][i].text,im[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){imc=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	imc[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	imc[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Campath","Campath");
O("Immuno Reduction","Immuno Reduction");
O("Other","Other");

newCat();
O("Campath","Campath");
O("Immuno Reduction","Immuno Reduction");
O("Other","Other");

newCat();
O("Campath","Campath");
O("Immuno Reduction","Immuno Reduction");
O("Other","Other");

newCat();
O("Campath","Campath");
O("Immuno Reduction","Immuno Reduction");
O("Other","Other");


newCat();
O("","");

} // if (v)

function relateIMC(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<imc[j].length;i++){
			options[i] = new Option(imc[j][i].text,imc[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){b=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	b[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	b[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Pre-Transplant Complication","Pre-Transplant Complication");
O("N,V,& D","N,V,& D");
O("Failure to Thrive","Failure to Thrive");
O("UTI","UTI");
O("Fever/Sepsis","Fever/Sepsis");
O("Cardiovascular","Cardiovascular");
O("Diabetes complications","Diabetes complications");
O("Other","Other");

newCat();
O("Pre-Transplant Complication","Pre-Transplant Complication");
O("Medical Complication","Medical Complication");
O("Other","Other");

newCat();
O("Lack of caregiver support","Lack of caregiver support");
O("Low motivation","Low motivation");
O("Debilitation","Debilitation");
O("Wound care","Wound care");
O("Other","Other");

newCat();
O("Lack of caregiver support","Lack of caregiver support");
O("Long term care for IV needs, PT, OT","Long term care for IV needs, PT, OT");
O("Debilitation","Debilitation");
O("Other","Other");



newCat();
O("","");

} // if (v)

function relateAT(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<b[j].length;i++){
			options[i] = new Option(b[j][i].text,b[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript">
if(v){c=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	c[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	c[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");



newCat();
O("Fungal","Fungal");
O("Bacterial","Bacterial");
O("Other","Other");

newCat();
O("","");
O("Valcyte","Valcyte");
O("Ganciclovir IV","Ganciclovir IV");
O("Cidofavir","Cidofavir");
O("Foscarnet","Foscarnet");
O("IVIG","IVIG");
O("Reduction immunosuppression","Reduction immunosuppression");
O("Cytogam (CMV IVIG)","Cytogam (CMV IVIG)");
O("Other","Other");

newCat();
O("Reactivation (no clinical signs)","Reactivation (no clinical signs)");
O("Disease (clinical signs)","Disease (clinical signs)");
O("Other","Other");

newCat();
O("Valcyte","Valcyte");
O("Ganciclovir IV","Ganciclovir IV");
O("Cidofavir","Cidofavir");
O("Foscarnet","Foscarnet");
O("IVIG","IVIG");
O("Reduction immunosuppression","Reduction immunosuppression");
O("Cytogam (CMV IVIG)","Cytogam (CMV IVIG)");
O("Other","Other");

newCat();
O("Fungal","Fungal");
O("Bacterial","Bacterial");
O("Viral","Viral");
O("Other","Other");

newCat();
O("Cellulitis","Cellulitis");
O("Necrotizing","Necrotizing");
O("Other","Other");

newCat();
O("C-diff","C-diff");
O("CMV","CMV");
O("Other","Other");


newCat();
O("","");

} // if (v)

function relateI(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<c[j].length;i++){
			options[i] = new Option(c[j][i].text,c[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript">
if(v){d=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	d[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	d[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");

newCat();
O("Liver","Liver");
O("Lung","Lung");
O("Bone","Bone");
O("Brain","Brain");
O("Other","Other");

newCat();
O("Liver","Liver");
O("Lung","Lung");
O("Bone","Bone");
O("Brain","Brain");
O("Other","Other");

newCat();
O("Liver","Liver");
O("Lung","Lung");
O("Bone","Bone");
O("Brain","Brain");
O("Other","Other");

newCat();
O("Liver","Liver");
O("Lung","Lung");
O("Bone","Bone");
O("Brain","Brain");
O("Other","Other");

newCat();
O("Liver","Liver");
O("Lung","Lung");
O("Bone","Bone");
O("Brain","Brain");
O("Other","Other");




} // if (v)

function relateC(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<d[j].length;i++){
			options[i] = new Option(d[j][i].text,d[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript">
if(v){e=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	e[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	e[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Normal","Normal");
O("Abnormal","Abnormal");
O("Unknown","Unknown");


newCat();
O("Normal","Normal");
O("Abnormal","Abnormal");
O("Unknown","Unknown");

newCat();
O("Normal","Normal");
O("Abnormal","Abnormal");
O("Unknown","Unknown");

newCat();
O("Normal","Normal");
O("Abnormal","Abnormal");
O("Unknown","Unknown");

newCat();
O("Normal","Normal");
O("Abnormal","Abnormal");
O("Unknown","Unknown");



} // if (v)

function relateCS(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<e[j].length;i++){
			options[i] = new Option(e[j][i].text,e[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>
<SCRIPT LANGUAGE="JavaScript">
if(v){f=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	f[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	f[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("","");

newCat();
O("Insulin","Insulin");
O("Oral agents","Oral agents");
O("Diet","Diet");
O("Other","Other");

newCat();
O("Angina stent","Angina stent");
O("Angina plasty","Angina plasty");
O("Angina Medical Management","Angina Medical Management");
O("Angina Revascularization","Angina Revascularization");
O("Arrthymia","Arrthymia");
O("Congestive Heart Failure","Congestive Heart Failure");
O("Myocardial infarction","Myocardial infarction");
O("Other","Other");


newCat();
O("Abscess","Abscess");
O("Edema","Edema");
O("Hepato-pulmonary","Hepato-pulmonary");
O("Pneumonia-bacterial","Pneumonia-bacterial");
O("Pneumonia-viral","Pneumonia-viral");
O("Pneumonia-unknown","Pneumonia-unknown");
O("Pulmonary Hypertension","Pulmonary Hypertension");
O("Other","Other");

newCat();
O("Treatment","Treatment");
O("Observation","Observation");
O("Other","Other");

newCat();
O("Insulin","Insulin");
O("Oral agents","Oral agents");
O("Diet","Diet");
O("Other","Other");

newCat();
O("Seizures","Seizures");
O("Stroke","Stroke");
O("Central Pontine Myelo.","Central Pontine Myelo.");
O("Peripheral nerve ","Peripheral nerve ");
O("Other","Other");

newCat();
O("Anemia","Anemia");
O("Erythrocytosis","Erythrocytosis");
O("Neutropenia","Neutropenia");
O("Other","Other");

newCat();
O("Successful","Successful");
O("Premature","Premature");
O("Misscarriage first trimester","Misscarriage first trimester");
O("Misscarriage second trimester","Misscarriage second trimester");
O("Terminated","Terminated");
O("Other","Other");

newCat();
O("","");


} // if (v)

function relateMG(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<f[j].length;i++){
			options[i] = new Option(f[j][i].text,f[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){p=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	p[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	p[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Alcohol relapse","Alcohol relapse");
O("Illicit Drug relapse","Illicit Drug relapse");
O("Smoking relapse","Smoking relapse");
O("Lack of care giver/family support","Lack of care giver/family support");
O("Psychiatric issues","Psychiatric issues");
O("Lack of funding","Lack of funding");
O("Medications","Medications");
O("Narcotic pain medications","Narcotic pain medications");
O("Other","Other");

newCat();
O("","");

newCat();
O("","");

newCat();
O("","");

newCat();
O("","");
} // if (v)

function relateP(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<p[j].length;i++){
			options[i] = new Option(p[j][i].text,p[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){s=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	s[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	s[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array
newCat();
O("Arm","Arm");
O("Legs","Legs");
O("Chest","Chest");
O("Spine","Spine");
O("Neck","Neck");
O("Head","Head");
O("Other","Other");

newCat();
O("","");

newCat();
O("Arm","Arm");
O("Legs","Legs");
O("Chest","Chest");
O("Spine","Spine");
O("Neck","Neck");
O("Other","Other");

newCat();
O("Sensipar","Sensipar");
O("Parathyroidectomy","Parathyroidectomy");
O("Other","Other");

newCat();
O("Normal","Normal");
O("Abnormal","Abnormal");
O("Other","Other");

newCat();
O("","");
} // if (v)

function relateS(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<s[j].length;i++){
			options[i] = new Option(s[j][i].text,s[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

<SCRIPT LANGUAGE="JavaScript">
if(v){pr=new Array(22);}

var catsIndex = -1;
var itemsIndex;

if (v) { // ns 2 fix
function newCat(){
	catsIndex++;
	pr[catsIndex] = new Array();
	itemsIndex = 0;
}

function O(txt,url) {
	pr[catsIndex][itemsIndex]=new myOptions(txt,url);
	itemsIndex++;
}

function myOptions(text,value){
	this.text = text;
	this.value = value;
}

// fill array

newCat();
O("","");

newCat();
O("-Enter location-","");
O("UWMC","UWMC");
<%
Set objRS1 =  Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from DialysisCenters order by ShortName", Oconn, 1, 3%>
i=1;
<%Do While Not objRS1.EOF%>
O("<%=objRS1("ShortName")%>","<%=objRS1("ShortName")%>");
i=i+1;
<%objRS1.MoveNext
Loop
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>

newCat();
O("-Enter location-","");
<%
Set objRS1 =  Server.CreateObject("ADODB.Recordset")
objRS1.Open "Select * from DialysisCenters order by ShortName", Oconn, 1, 3%>
i=1;
<%Do While Not objRS1.EOF%>
O("<%=objRS1("ShortName")%>","<%=objRS1("ShortName")%>");
i=i+1;
<%objRS1.MoveNext
Loop
'Close and dereference database objects
objRS1.Close
Set objRS1 = Nothing%>



newCat();
O("","");

newCat();
O("","");


newCat();
O("","");


newCat();
O("","");

newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
newCat();
O("","");
} // if (v)

function relatePR(formName,elementNum,j) {
if(v){

	with (document.GOfrmDisplay.txtNewTreatment) {
		for(i=options.length-1;i>0;i--) options[i] = null; // null out in reverse order (bug workarnd)
		for(i=0;i<pr[j].length;i++){
			options[i] = new Option(pr[j][i].text,pr[j][i].value);
		}
		options[0].selected = true;
	}

}
}
function IEsetup(){
	if(!document.all) return;
	IE5 = navigator.appVersion.indexOf("5.")!=-1;
	if(!IE5) {
		for (i=0;i<document.forms.length;i++) {
			document.forms[i].reset();
		}
	}
}

window.onload = IEsetup;

//-->
</SCRIPT>

	</HEAD>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0" ID="Table1">

			<tr>

					<p>


	<%adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					If Len(Request.QueryString ("IPID"))>0 Then
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpageInPatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IPID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("IPID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

				<td valign="top" width="597">

					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table2">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="center" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							<td align=right><input type=button value=Print onclick='window.print();'></input></td>
							</tr>
					</table>

					<hr>

					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table4">
						<tr><td><p>Admit Date: <font color="Red"><%=objRS2("AdmitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Admit Reason: <font color="Red"><%=objRS2("Reason")%></font></p></td>

					</tr>
					</table>

					<hr color="#191995">
			<%ElseIf Len(Request.QueryString ("VID"))>0 Then
				Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientFUVisit"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "VID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("VID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table5">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="center" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							<td align=right><input type=button value=Print onclick='window.print();'></input></td>
							</tr>
					</table>

					<hr>
					<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table7">
						<tr><td><p>Visit Date: <font color="Red"><%=objRS2("VisitDate")%></font></p></td>
							<td><p>Program: <font color="Red"><%=objRS2("Program")%></font></p></td>
							<td ><p>Physician: <font color="Red"><%=objRS2("FName")&" "&objRS2("LName")%></font></p></td>

					</tr>
					</table>
					<hr color="#191995">
			<%Else
					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfo"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "ID"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("ID")
					objCmd2.Parameters.Append objParm2

					Set objRS2 = objCmd2.Execute
					%>

				<td valign="top" width="597">
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" ID="Table8">
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="center" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							<td align=right><input type=button value=Print onclick='window.print();'></input></td>
							</tr>
					</table>

			<%End If


			'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")

			If Len(Request.Form("SubmitChangeSave"))>0 Then

				'Set required variables
				adCmdText = 1

				Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select* from Events where (PatientID =" & Request.QueryString("ID")&") ", oConn, 1, 3

				Do While not objRS1.EOF
				If objRS1("EventID")=Int(Request.Form("txtEventID")) then

			    If Len(Request.Form("txtDate"&objRS1("EventID"))) = 0 Then
					oConn.Execute("DELETE FROM Events WHERE PatientID = " & Request.QueryString("ID") & " AND EventID = " & objRS1("EventID"))
				Else
				strSQL = "UPDATE Events SET "

				'Add the value to the SQL string
				strSQL = strSQL & "EventDate = '"& Cstr(Request.Form("txtDate"&objRS1("EventID"))) & "'"
				strSQL = strSQL & ", Area = '"& Cstr(Request.Form("txtArea"&objRS1("EventID")))&"'"
				strSQL = strSQL & ", Type = '"& Cstr(Request.Form("txtType"&objRS1("EventID")))&"'"
				strSQL = strSQL & ", OtherType = '"& Cstr(newstr(Request.Form("txtOtherType"&objRS1("EventID"))))&"'"
				strSQL = strSQL & ", Treatment = '"& Cstr(newstr(Request.Form("txtTreatment"&objRS1("EventID"))))&"'"
				strSQL = strSQL & ", OtherTreatment = '"& Cstr(newstr(Request.Form("txtOtherTreatment"&objRS1("EventID"))))&"'"
				strSQL = strSQL & ", EnteredBy = '"& Cstr(UserRS("UserName"))&" "&Date&"'"
				strSQL = strSQL & ", EnteringUser = '"&Session("user_id")&"'"

				If Request.Form("chkGraftLoss"&objRS1("EventID"))=1 Then
					strSQL = strSQL & ", LeadsToLoss = 1"
				Else
					strSQL = strSQL & ", LeadsToLoss = 0"
				End If
				If Request.Form("chkMDReview"&objRS1("EventID"))=1 Then
					strSQL = strSQL & ", MDReview = 1"
				Else
					strSQL = strSQL & ", MDReview = 0"
				End If
				If Len(Request.Form("txtResolvedDate"&objRS1("EventID")))>0 Then
				strSQL = strSQL & ", ResolvedDate = '"& Cstr(Request.Form("txtResolvedDate"&objRS1("EventID"))) & "'"
				Else
				strSQL = strSQL & ", ResolvedDate = Null"
				End If
				If Len(Request.Form("txtReportDate"&objRS1("EventID")))=0 Then
					strSQL = strSQL & ", ReportDate = Null"
				Else
					strSQL = strSQL & ", ReportDate = '"& Cstr(Request.Form("txtReportDate"&objRS1("EventID"))) & "'"
				End If
				'Set the Where clause
				strSQL = strSQL & " Where (EventID =" & objRS1("EventID")&") "

				'Create the command object
				Set objCmd3 = Server.CreateObject("ADODB.Command")

				'Set the command object properties
				Set objCmd3.ActiveConnection = oConn
				objCmd3.CommandText = strSQL
				objCmd3.CommandType = adCmdText

				'Execute the command
				objCmd3.Execute

				'Close and dereference database objects
				Set objCmd3 = Nothing
				End If
				End IF
				objRS1.MoveNext
				Loop

				objRS1.Close
				Set objRS1 = Nothing
			End IF
			If Request.Form("ActionDemo") = "Save" Then

					adCmdText = 1

					'Start building the SQL string to update PatientDemo table
					strSQL = "UPDATE PatientDemographic SET "

					'Add the value to the SQL string
					If Len(Request.Form("txtDeathDate"))=0 Then
						strSQL = strSQL & "DeathDate = Null"
					Else
						strSQL = strSQL & "DeathDate = '"& Cstr(Request.Form("txtDeathDate"))&"'"
					End If

					strSQL = strSQL & ", CauseDeath ='"&Cstr(Request.Form("txtCauseDeath")) & "' "
					strSQL = strSQL & ", DeathSpec = '" &Cstr(Request.Form("txtDeathSpec")) & "' "

					'Set the Where clause
					strSQL = strSQL & " Where (PatientID =" & Request.QueryString("ID")&") "

					'Create the command object
					Set objCmd3 = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd3.ActiveConnection = oConn
					objCmd3.CommandText = strSQL
					objCmd3.CommandType = adCmdText

					'Execute the command
					objCmd3.Execute

					'Close and dereference database objects
					Set objCmd3 = Nothing

					Set objRS2 = objCmd2.Execute

			End If

			If Request.Form("Action") = "Save" Then
					'Set required variables
					adCmdText = 1

					If Len(Request.Form("txtDate"))>0 Then
					'Start building the SQL string
					strInsert = "Insert into Events (PatientID"
					strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

					strInsert = strInsert & ", EventDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtDate"))&"' "

					If Len(Request.Form("txtReportDate"))>0 Then
					strInsert = strInsert & ", ReportDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtReportDate"))&"' "
					End If

					strInsert = strInsert & ", EnteredBy"
					strValues = strValues &", '"& Cstr(UserRS("UserName"))&" "&Date&"'"

					strInsert = strInsert & ", EnteringUser"
					strValues = strValues &", '"&Session("user_id")&"'"


					strInsert = strInsert & ", Area"
					strValues = strValues &", '" & Cstr(Request.Form("txtArea"))&"' "


					strInsert = strInsert & ", Type"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewType"))&"' "

					If Len(Request.Form("txtNewOtherType"))>0 Then
					strInsert = strInsert & ", OtherType"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOtherType")))&"' "
					End If


					If Len(Request.Form("txtNewTreatment"))>0 Then
					strInsert = strInsert & ", Treatment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewTreatment")))&"' "
					End If

					If Len(Request.Form("txtNewOtherTreatment"))>0 Then
					strInsert = strInsert & ", OtherTreatment"
					strValues = strValues &", '" & Cstr(newstr(Request.Form("txtNewOtherTreatment")))&"' "
					End If

					If Len(Request.Form("txtNewResolvedDate"))>0 Then
					strInsert = strInsert & ", ResolvedDate"
					strValues = strValues &", '" & Cstr(Request.Form("txtNewResolvedDate"))&"' "
					End If

					If Request.Form("chkNewGraftLoss")=1 Then
					strInsert = strInsert & ", LeadsToLoss"
					strValues = strValues &", 1 "
					End If

					If Request.Form("chkNewMDReview")=1 Then
					strInsert = strInsert & ", MDReview"
					strValues = strValues &", 1 "
					End If

					'Create the command object
					Set objCmd = Server.CreateObject("ADODB.Command")

					'Set the command object properties
					Set objCmd.ActiveConnection = oConn
					objCmd.CommandText = strInsert &") "& strValues &")"
					objCmd.CommandType = adCmdText

					'Execute the command
					objCmd.Execute
					'Close and dereference database objects
					Set objCmd = Nothing


					'Insert J-Stent date in J-Stent Procedure screen
					If Request.Form("txtNewType")="J-stent Removed" then

					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				            objRS1.Open "Select ProcID from JStentProc where (PatientID = " & Request.QueryString("ID")&") order by PlacementDate desc " , Oconn, 1, 3

					            oConn.Execute("UPDATE JStentProc SET RemovalDate='"&Request.Form("txtDate")&"' " & _
			    	             " WHERE (ProcID =" & objRS1("ProcID")&")")

					        'Close and dereference database objects
				            objRS1.Close
				            Set objRS1 = Nothing
					End If
					
					'Insert COVID infection in ID Review/All tx Coronavirus screen
					If Request.Form("txtNewType")="COVID infection" then

					        Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				            objRS1.Open "Select * from max_adm.IDReviewCOVID where (PatientID = " & Request.QueryString("ID")&") and  CollectDate > DateAdd(day,-3,'"&Request.Form("txtDate")&"') " , Oconn, 1, 3
                            if objRS1.EOF then
					            oConn.Execute("INSERT INTO max_adm.IDReviewCOVID (PatientID,Organ,CollectDate,Site,Result,Status,UpdateDate)" & _
			    	            " VALUES ("&Request.QueryString("ID")&",'Liver','"&Request.Form("txtDate")&"','COVID-19 External Result','Positive','F','" &Now&"')")
                            End If
					        'Close and dereference database objects
				            objRS1.Close
				            Set objRS1 = Nothing
					End If
					

				End If

			End IF
						%>



					<font face="Arial Black">Death Event</font>

					<Table border=1 cellpadding="0" cellspacing="0" width="100%" ID="Table3">
						<tr><form name="GOfrmDisplayDemo" action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="ActionDemo" value="Save">
							<td  bgcolor="#dbdbdb">Death Date</td>
							<td  bgcolor="#dbdbdb">Cause of Death</td>
							<td  bgcolor="#dbdbdb">Specify</td>
						</tr>
						<tr><td><input type=text name=txtDeathDate size=9 onBlur="validate_date(this,'Death Date')" maxlength=10 value=<%=objRS2("DeathDate")%> ></td>


							<%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
							objRS1.Open "Select * from CauseOfDeath order by Description", oConn, 1, 3
								%>
							<td ><select name=txtCauseDeath ID="Select1">
							<option></option>
							<%
							'Loop through the recordset adding each coordinators to the combo box
							Do While Not objRS1.EOF%>
							<option value="<%=objRS1("Code")&" - "& objRS1("Description")%>" <% If objRS2("CauseDeath")=objRS1("Code")&" - "&objRS1("Description") Then Response.Write "Selected"%>>
							<%=objRS1("Code")&" - "& objRS1("Description")%></option>
							<%
							objRS1.MoveNext
							Loop

							'Close and dereference database objects
							objRS1.Close
							Set objRS1 = Nothing

							%>
							</select></td>
							<td  ><input type=text name=txtDeathSpec size=15 maxlength=50
									value="<%=objRS2("DeathSpec")%>" ></td>
						</tr>
				</table>
					<%If FullAccess then%>
								<input type=submit name=btnSubmit value="Save" >
								<Input Type="reset" Value="Reset" >
					<%end If%>
					</form>
			<br /><font face="Arial Black">Graft Loss Event</font>


			<Table border=1 cellpadding="0" cellspacing="0" >
						<tr>
							<td  bgcolor="#dbdbdb">Date Occured<font color="Red">*</font></td>
							<td bgcolor="#dbdbdb">Date Reported</td>
							<td align="center" bgcolor="#dbdbdb">Area of Complication <font color="Red">*</font></td>
							<td align="center" bgcolor="#dbdbdb"><font size="-15">...............................</font>Type<font size="-15">...............................</font></td>
							<td  align="center" bgcolor="#dbdbdb"><font size="-15">...............................</font>Treatment<font size="-15">...............................</font></td>
							<td  align="center" bgcolor="#dbdbdb">Date Resolved</td>
							<td  align="center"  bgcolor="#dbdbdb">Lead to graft loss</td>
							<td  align="center"  bgcolor="#dbdbdb">Request MD Review</td>
							<td  align="center"  bgcolor="#dbdbdb">&nbsp;</td>
						</tr>

						<tr>
						<%If Request.Form("ActionSubmitAreaGF")="Next" then%>
						<td><form name="GOfrmDisplay" action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="Action" value="Save" >
							<input type=text name=txtDate value="<%=Request.Form("txtNewDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
						<td><input type=text name=txtReportDate value="<%=Request.Form("txtNewReportDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
						<td align="center"><input type="hidden" name="txtArea" value="<%=Request.Form("txtNewArea")%>">
							<%=Request.Form("txtNewArea")%></td>
						<td align="center">

							<%If Request.Form("txtNewArea")="Liver Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateLA(this.form,0,this.selectedIndex)" ID="Select22">
											<option></option>
											<Option>Liver graft loss

										</Select>
							<%ElseIf Request.Form("txtNewArea")="Intestine Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateIA(this.form,0,this.selectedIndex)" ID="Select23">
											<option></option>
											<Option>Intestine graft loss

										</Select>
							<%ElseIf Request.Form("txtNewArea")="Renal Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateKA(this.form,0,this.selectedIndex)" ID="Select24">
											<option></option>
											<Option>Kidney graft loss

										</Select>
							<%ElseIf Request.Form("txtNewArea")="Pancreas Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relatePA(this.form,0,this.selectedIndex)" ID="Select25">
											<option></option>
											<Option>Pancreas graft loss

										</Select>

							<%ElseIf Request.Form("txtNewArea")="Heart Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateHA(this.form,0,this.selectedIndex)">
											<option></option>
											<Option>Heart graft loss

										</Select>

							<%End If%>
							<input type=text name="txtNewOtherType"  size=25 ></td>

						<td align="center">	<Select name=txtNewTreatment >

											</Select>
								<textarea rows=3 cols=25 name="txtNewOtherTreatment" ></textarea></td>

						<td><input type=text name="txtNewResolvedDate" size=8 ></td>
						<td align="center"><input type=checkbox name="chkNewGraftLoss" value=1></td>
						<td align="center"><input type=checkbox name="chkNewMDReview" value=1></td>
						<td align="center"><input type="submit" name="Submit" value="Save" ></form></td>
						<%elseIf Len(Request.Form("SubmitChange"))=0 then %>
							<td><FORM  Name="f1" METHOD=POST action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" >
								<input type=text name=txtNewDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
							<td><input type=text name="txtNewReportDate" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center">
								<SELECT NAME="txtNewArea" >
											<option></option>
											<OPTION >Liver Allograft
											<OPTION >Intestine Allograft
											<OPTION >Renal Allograft
											<OPTION >Pancreas Allograft
											<OPTION >Heart Allograft
											</Select>

										<input type="submit" name="SubmitAreaGF" value="Next" >
										<input type="hidden" name="ActionSubmitAreaGF" value="Next" >

										</form></td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						<%end IF%>



					</tr>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&" and (Type ='Liver graft loss'  or Type ='Kidney graft loss' or Type ='Pancreas graft loss' or Type ='Intestine graft loss' or Type ='Heart graft loss') order by EventDate Desc" , oConn, 1, 3

						Do While not objRS1.EOF
						%>
						<tr><FORM   METHOD=POST action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" >
							<td><%=objRS1("EventDate")%></td>
							<td><%=objRS1("ReportDate")%>&nbsp;</td>
							<td align="center"><%=objRS1("Area")%>&nbsp;</td>
							<td align="center"><%=objRS1("Type")%><%If Len(objRS1("Type"))>0 then response.write ". " %><%=objRS1("OtherType")%>&nbsp;</td>
							<td align="center">

							<%=objRS1("Treatment")&" "&objRS1("OtherTreatment")%>&nbsp;</td>

							<td><%=objRS1("ResolvedDate")%>&nbsp;</td>
							<td align="center"><% If objRS1("LeadsToLoss") then%>
										<font face="Wingdings" size="+2">ü</font>
										<%end If%>
								&nbsp;</td>

							<td align="center"><% If objRS1("MDReview") then%>
										<font face="Wingdings" size="+2">ü</font>
										<%end If%>
								&nbsp;</td>

							<td><%if objRS1("Type")="Biopsy performed" or ISNull(objRS1("EnteringUser")) or objRS1("EnteringUser")=Session("user_id") then%>
								<input type="submit" name="SubmitChange" value="Change">
								<input type="hidden" name="txtChangeEventID" value=<%=objRS1("EventID")%> >
							<%End IF%>
							</td>
							</form>

						</tr>
						<tr>  <td colspan="9"><font size="-2">entered by : <%=objRS1("EnteredBy")%></font></td></tr>
						<%
						objRS1.MoveNext
						Loop%>
						<tr><td colspan="9"><p><font color="Red">If medication given, enter dose and start date in Medication section</font></P>
					</td>
					</tr>

					</table>


			<br /><font face="Arial Black">Other Events</font>

		<Table border=1 cellpadding="0" cellspacing="0" >
						<tr>
							<td  bgcolor="#dbdbdb">Date Occured<font color="Red">*</font></td>
							<td bgcolor="#dbdbdb">Date Reported</td>
							<td align="center" bgcolor="#dbdbdb">Area of Complication <font color="Red">*</font></td>
							<td align="center" bgcolor="#dbdbdb"><font size="-15">...............................</font>Type<font size="-15">...............................</font></td>
							<td  align="center" bgcolor="#dbdbdb"><font size="-15">...............................</font>Treatment<font size="-15">...............................</font></td>
							<td  align="center" bgcolor="#dbdbdb">Date Resolved</td>
							<td  align="center"  bgcolor="#dbdbdb">Lead to graft loss</td>
							<td  align="center"  bgcolor="#dbdbdb">Request MD Review</td>
							<td  align="center"  bgcolor="#dbdbdb">&nbsp;</td>
						</tr>

						<tr>
						<%If Request.Form("ActionSubmitArea")="Next" then%>
						<td><form name="GOfrmDisplay" action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" method=post >
								<input type="hidden" name="Action" value="Save" >
							<input type=text name=txtDate value="<%=Request.Form("txtNewDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
						<td><input type=text name=txtReportDate value="<%=Request.Form("txtNewReportDate")%>" size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
						<td align="center"><input type="hidden" name="txtArea" value="<%=Request.Form("txtNewArea")%>">
							<%=Request.Form("txtNewArea")%></td>
						<td align="center">
							<%If Request.Form("txtNewArea")="General Surgical" then%>

										<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateGS(this.form,0,this.selectedIndex)" >
											<OPTION >Abscess
											<OPTION >Abscess Abdominal
											<OPTION >Abscess Peri-Renal
											<OPTION >Abscess Peri-Pancreatitic
											<OPTION >Bowel obstruction
											<OPTION >Bowel perforation
											<OPTION >Decubitus ulcers
											<OPTION >Incisional hernia
											<OPTION >Lymphocele
											<OPTION >Pancreatitis
											<OPTION >Peripheral nerve injury
											<OPTION >Vascular access, primary
											<OPTION >Vascular access, revision
											<OPTION >Wound dehiscence
											<OPTION >Wound infection
											<OPTION >Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Liver Tx Surgical" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateLT(this.form,0,this.selectedIndex)" ID="Select9">
											<Option >Abdominal compartment syndrome
											<Option >Biliary tract stenosis
											<Option>Biliary tract leaking
											<option>Biopsy performed
											<Option>Bleeding
											<Option>Hepatic vein thrombosis
											<OPTION>Hepatic vein stenosis
											<OPTION>Hepatic arterial thrombosis
											<OPTION>Hepatic arterial stenosis
											<OPTION>IVC stenosis
											<OPTION>Outflow obstruction
											<OPTION>Portal vein thrombosis
											<OPTION>Partial-portal vein thrombosis
											<OPTION>Portal vein stenosis
											<OPTION>Hematoma of liver
											<OPTION>Liver Abscess
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Renal Tx Surgical" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateKT(this.form,0,this.selectedIndex)" ID="Select10">
											<Option>Bladder Leakage
											<option>Biopsy performed
											<Option>Bleeding of kidney
											<Option>Hematoma of kidney
											<OPTION>Lymphocele
											<OPTION>Renal artery thrombosis
											<OPTION>Renal artery stenosis
											<OPTION>Renal vein thrombosis
											<OPTION>Renal vein stenosis
											<OPTION>Ureteral leakage - anastomotic
											<OPTION>Ureteral leakage - ureter
											<OPTION>Ureteral stenosis
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Pancreas Tx Surgical" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relatePT(this.form,0,this.selectedIndex)" ID="Select11">
											<option>Biopsy performed
											<Option>Bleeding of pancreas
											<Option>Duodenal Leak
											<Option>Enteric drainage
											<OPTION>Anastomosis bladder leak
											<OPTION>Anastomosis bowel leak
											<OPTION>Arterial Reconstruction thrombosis
											<OPTION>Arterial Reconstruction stenosis
											<OPTION>Arterial thrombosis
											<OPTION>Pancreatic acites
											<OPTION>Portal vein thrombosis
											<OPTION>Portal vein stenosis
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Heart Tx Surgical" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateHT(this.form,0,this.selectedIndex)">
											<OPTION>Infection
											<OPTION>Bleeding
											<OPTION>Blood clot
											<OPTION>Breathing problems
											<OPTION>Kidney failure
											<OPTION>Coronary allograft vasculopathy
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Liver Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateLA(this.form,0,this.selectedIndex)" ID="Select12">
											<Option >
											<Option>Liver graft loss
											<option>Delayed Graft Function
											<Option>Recurrent liver disease
											<Option>Liver Rejection acute
											<OPTION>Liver Rejection chronic
											<OPTION>Hepatitis
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Intestine Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateIA(this.form,0,this.selectedIndex)" ID="Select18">
											<Option >
											<Option>Intestine graft loss
											<option>Delayed Graft Function
											<Option>Recurrent intestine disease
											<Option>Intestine Rejection acute
											<OPTION>Intestine Rejection chronic
											<OPTION>Hepatitis
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Renal Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateKA(this.form,0,this.selectedIndex)" ID="Select13">
											<Option>
											<Option>Kidney graft loss
											<option>Delayed Graft Function
											<Option>Recurrent disease
											<Option>Recurrent disease treatment
											<Option>Kidney Rejection acute
											<Option>Kidney Rejection antibody mediated
											<Option>Kidney Rejection chronic
											<Option>Kidney Rejection hyperacute
											<Option>BK Nephropathy
											<Option>UTI
											<Option>Recurrent UTI's
											<Option>Nephrolithiasis
											<Option>Hematuria
											<Option>Proteinuria
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Pancreas Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relatePA(this.form,0,this.selectedIndex)" ID="Select14">
											<Option>
											<Option>Pancreas graft loss
											<option>Delayed Graft Function
											<Option>Recurrent disease
											<Option>Pancreas Rejection acute
											<Option>Pancreas Rejection chronic
											<Option>Pancreatitis
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Heart Allograft" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateHA(this.form,0,this.selectedIndex)">
											<Option>
											<Option>Heart graft loss
											<option>Delayed Graft Function
											<Option>Recurrent disease
											<Option>Heart Rejection acute
											<Option>Heart Rejection chronic
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Admission/Transfer" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateAT(this.form,0,this.selectedIndex)" ID="Select2">
											<Option >Hospital
											<Option>ICU
											<Option>Skilled Nursing Facility
											<Option>Rehab
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Post-Donation Complications" then%>
									<select name="txtNewType" CLASS=saveHistory onChange="relatePDC(this.form,0,this.selectedIndex)" size=15 multiple>
											<Option>Conversion to Open
											<Option>Revisit to OR
											<Option>DVT
											<Option>Transfusion
											<Option>Readmission
											<Option>Pneumonia
											<Option>UTI
											<Option>Renal Failure
											<Option>Nerve Injury
											<Option>Chronic Pain
											<Option>Psychiatric Issue
											<Option>Hernia
											<Option>Bowel Obstruction
											<Option>Hypertension
											<Option>Other
									</Select><br>
									(To select multiple, hold down 'Ctrl' and click each.)
							<%ElseIf Request.Form("txtNewArea")="Immunosuppression" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateIM(this.form,0,this.selectedIndex)" ID="Select15">
											<Option >Tacrolimus
											<Option>Steroids
											<Option>Rapamune
											<Option>Cyclosporine
											<Option>Cellcept
											<Option>Myfortic
											<Option>Leflunomide
											<Option>Azathioprine
											<Option>Self Discontinued
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Immuno Complications" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateIMC(this.form,0,this.selectedIndex)" ID="Select17">
											<Option >GVHD Skin
											<Option >GVHD Gut
											<Option >Leukopenia/Neutropenia
											<Option>Skin rash

											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Infection" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateI(this.form,0,this.selectedIndex)" ID="Select3">
											<Option >COVID infection
											<Option >UTI
											<Option>HCV treatment
											<Option>CMV infection
											<Option>CMV treatment
											<Option>Sepsis
											<Option>Skin
											<Option>Colon
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Cancer" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateC(this.form,0,this.selectedIndex)" ID="Select4">
											<Option >
											<Option >Donor related
											<Option >Recurrence of pre-tx tumor
											<Option >De Novo solid tumor
											<Option >Lymphoma
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Cancer Screening" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateCS(this.form,0,this.selectedIndex)" ID="Select5">
											<Option >Colonoscopy
											<Option>PSA
											<Option>Mammogram
											<Option>PAP smear
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Medical General" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateMG(this.form,0,this.selectedIndex)" ID="Select6">
											<Option >
											<Option >Diabetes onset
											<Option >Cardiac
											<Option>Pulmonary
											<Option>Hypertension
											<Option>Glucose intolerance
											<Option>Neurological
											<Option>Hematological
											<Option>Pregnancy
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Procedures" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relatePR(this.form,0,this.selectedIndex)" ID="Select16">
											<option>Angio-tube check
											<Option >Acute dialysis
											<Option>Chronic dialysis
											<option>Colonoscopy
											<option>EGD
											<option>ERCP
											<option>EUS
											<Option>J-stent Added
											<Option>J-stent Removed
											<Option >Parcentesis
											<Option>Percutaneous Nephrostomy placement
											<Option>PICC line placement
											<Option>PTC with drain placement
											<Option >T-tube Pull
											<Option >TIPSS
											<Option>Thorcentesis
											<Option>Transfusion
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Psychosocial" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateP(this.form,0,this.selectedIndex)" ID="Select7">
											<Option >Non-compliant
											<Option>Incarceration
											<Option>Divorce
											<Option >Expired
											<OPTION>Other
										</Select>
							<%ElseIf Request.Form("txtNewArea")="Skeletal" then%>
									<SELECT NAME="txtNewType" CLASS=saveHistory onChange="relateS(this.form,0,this.selectedIndex)" ID="Select8">
											<Option >Broken Bone
											<Option>Amputation
											<Option>Contusion
											<Option>Hyperparathyroidism
											<option>Dexa scan
											<OPTION>Other
										</Select>

							<%End If%>
							<input type=text name="txtNewOtherType"  size=25 ></td>

						<td align="center">	<Select name=txtNewTreatment >

											</Select>
								<textarea rows=3 cols=25 name="txtNewOtherTreatment" ></textarea></td>

						<td><input type=text name="txtNewResolvedDate" size=8 ></td>
						<td align="center"><input type=checkbox name="chkNewGraftLoss" value=1></td>
						<td align="center"><input type=checkbox name="chkNewMDReview" value=1></td>
						<td align="center"><input type="submit" name="Submit" value="Save" ></form></td>
						<%elseIf Len(Request.Form("SubmitChange"))=0 then %>
							<td><FORM  Name="f1" METHOD=POST action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" >
								<input type=text name=txtNewDate size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
							<td><input type=text name="txtNewReportDate" size=9 onBlur="validate_date(this,'Date')" maxlength=10></td>
							<td align="center">
								<SELECT NAME="txtNewArea" >
											<OPTION >General Surgical
											<OPTION >Liver Tx Surgical
											<OPTION >Renal Tx Surgical
											<OPTION >Pancreas Tx Surgical
											<OPTION >Heart Tx Surgical
											<OPTION >Liver Allograft
											<OPTION >Intestine Allograft
											<OPTION >Renal Allograft
											<OPTION >Pancreas Allograft
											<OPTION >Heart Allograft
											<OPTION >Admission/Transfer
											<Option >Post-Donation Complications
											<Option >Immunosuppression
											<Option >Immuno Complications
											<Option >Infection
											<Option >Cancer
											<Option >Cancer Screening
											<Option >Medical General
											<Option >Procedures
											<Option >Psychosocial
											<Option >Skeletal
											<Option >Other
											</Select>

										<input type="submit" name="SubmitArea" value="Next" >
										<input type="hidden" name="ActionSubmitArea" value="Next" >

										</form></td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
							<td>&nbsp;</td>
						<%end IF%>



					</tr>

					<%Set objRS1 = Server.CreateObject("ADODB.Recordset")
						objRS1.Open "Select * From Events Where PatientID="&Request.QueryString("ID")&"  order by EventDate Desc" , oConn, 1, 3

						Do While not objRS1.EOF

						If objRS1("EventID")=Int(Request.Form("txtChangeEventID")) then %>
						<tr><FORM   METHOD=POST action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" >
							<td><input type=text name=txtDate<%=objRS1("EventID")%> value=<%=objRS1("EventDate")%> size=9 onBlur="validate_date(this,'Date')" maxlength=10 ></td>
							<td><input type=text size=9 onBlur="validate_date(this,'Date')" maxlength=10 name=txtReportDate<%=objRS1("EventID")%> value=<%=objRS1("ReportDate")%> ></td>
							<td><input type=text name="txtArea<%=objRS1("EventID")%>" size=25 maxlength=50 value="<%=objRS1("Area")%>" ></td>
							<td><input type=text name="txtType<%=objRS1("EventID")%>" size=25 maxlength=50 value="<%=objRS1("Type")%>" >
							<input type=text name="txtOtherType<%=objRS1("EventID")%>" size=25  value="<%=objRS1("OtherType")%>"></td>
							<td><input type=text name="txtTreatment<%=objRS1("EventID")%>" size=25 maxlength=50 value="<%=objRS1("Treatment")%>" ID="Text1">
							<textarea rows=3 cols=25 name="txtOtherTreatment<%=objRS1("EventID")%>" ><%=objRS1("OtherTreatment")%></textarea></td>
							<td><input type=text name="txtResolvedDate<%=objRS1("EventID")%>" size=8 value="<%=objRS1("ResolvedDate")%>" ></td>
							<td align="center"><input type=checkbox name="chkGraftLoss<%=objRS1("EventID")%>" value=1 <% If objRS1("LeadsToLoss") then Response.Write "Checked"%> ></td>
							<td align="center"><input type=checkbox name="chkMDReview<%=objRS1("EventID")%>" value=1 <% If objRS1("MDReview") then Response.Write "Checked"%> ></td>
							<td align="center">
								<input type="submit" name="SubmitChangeSave" value="Save">
								<input type="hidden" name=txtEventID value=<%=objRS1("EventID")%> >

							</form></td>

						</tr>
						<tr>  <td colspan="9"><font size="-2">entered by : <%=objRS1("EnteredBy")%></font></td></tr>
						<%Else%>
						<tr><FORM   METHOD=POST action="medicalEvent.asp?ID=<%=Request.QueryString("ID")%>&IPID=<%=Request.QueryString("IPID")%>&VID=<%=Request.QueryString ("VID")%>" >
							<td><%=objRS1("EventDate")%></td>
							<td><%=objRS1("ReportDate")%>&nbsp;</td>
							<td align="center"><%=objRS1("Area")%>&nbsp;</td>
							<td align="center"><%=objRS1("Type")%><%If Len(objRS1("Type"))>0 then response.write ". " %><%=objRS1("OtherType")%>&nbsp;</td>
							<td align="center">

							<%=objRS1("Treatment")&" "&objRS1("OtherTreatment")%>&nbsp;</td>

							<td><%=objRS1("ResolvedDate")%>&nbsp;</td>
							<td align="center"><% If objRS1("LeadsToLoss") then%>
										<font face="Wingdings" size="+2">ü</font>
										<%end If%>
								&nbsp;</td>

							<td align="center"><% If objRS1("MDReview") then%>
										<font face="Wingdings" size="+2">ü</font>
										<%end If%>
								&nbsp;</td>

							<td><%if objRS1("Type")="Biopsy performed" or ISNull(objRS1("EnteringUser")) or objRS1("EnteringUser")=Session("user_id") then%>
								<input type="submit" name="SubmitChange" value="Change">
								<input type="hidden" name="txtChangeEventID" value=<%=objRS1("EventID")%> >
							<%End IF%>
							</td>
							</form>

						</tr>
						<tr>  <td colspan="9"><font size="-2">entered by : <%=objRS1("EnteredBy")%></font></td></tr>
						<%End If
						objRS1.MoveNext
						Loop%>
						<tr><td colspan="9"><p><font color="Red">If medication given, enter dose and start date in Medication section</font></P>
					</td>
					</tr>

					</table>

	<p> View the <a href="../patient/eventsTaxonomy.asp" target="report">taxonomy</a></p>

	<%

		objRS2.Close
		Set objRS2 = Nothing
		Set objParm2 = Nothing
		Set objCmd2 = Nothing
		UserRS.Close
		Set UserRS=Nothing
		oConn.Close
		Set oConn = Nothing
			%>
					</p>

					</td>
			</tr>
		</table>
	</body>

</html>

