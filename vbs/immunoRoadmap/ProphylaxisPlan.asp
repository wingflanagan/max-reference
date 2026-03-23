<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">
		
		
		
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

<!-- Original:  Nannette Thacker -->
<!-- http://www.shiningstar.net -->
<!-- Begin
function checkNumeric(objName,minval, maxval,comma,period,hyphen)
{
	var numberfield = objName;
	if (chkNumeric(objName,minval,maxval,comma,period,hyphen) == false)
	{
		numberfield.select();
		numberfield.focus();
		return false;
	}
	else
	{
		return true;
	}
}

function chkNumeric(objName,minval,maxval,comma,period,hyphen)
{
// only allow 0-9 be entered, plus any values passed
// (can be in any order, and don't have to be comma, period, or hyphen)
// if all numbers allow commas, periods, hyphens or whatever,
// just hard code it here and take out the passed parameters
var checkOK = "0123456789" + comma + period + hyphen;
var checkStr = objName;
var allValid = true;
var decPoints = 0;
var allNum = "";

for (i = 0;  i < checkStr.value.length;  i++)
{
ch = checkStr.value.charAt(i);
for (j = 0;  j < checkOK.length;  j++)
if (ch == checkOK.charAt(j))
break;
if (j == checkOK.length)
{
allValid = false;
break;
}
if (ch != ",")
allNum += ch;
}
if (!allValid)
{
alertsay = "Please enter only these values \""
alertsay = alertsay + checkOK + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}

// set the minimum and maximum
var chkVal = allNum;
var prsVal = parseInt(allNum);
if (chkVal != "" && !(prsVal >= minval && prsVal <= maxval))
{
alertsay = "Please enter a value greater than or "
alertsay = alertsay + "equal to \"" + minval + "\" and less than or "
alertsay = alertsay + "equal to \"" + maxval + "\" in the \"" + checkStr.name + "\" field."
alert(alertsay);
return (false);
}
}
//  End -->


function PopulateDueDate(thisdate){
    var dropdown = document.getElementById("idNewDueWeeks");
    var field = document.getElementById("idNewDueDate");
    var d = new Date(thisdate);
    var y = d.getFullYear();
    if (dropdown.options[dropdown.selectedIndex].value == "4 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 2;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "6 weeks") 
    {
    var dd = d.getDate() + 14;
    var mm = d.getMonth() + 2;
    if (dd > 30){dd = dd-30;  mm++;}
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "12 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 4;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "24 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 7;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
 }
   
function ChangeDueDate(thisdate, id){
    var dropdown = document.getElementById('idDueWeeks'+id);
    var field = document.getElementById('idDueDate'+id);
    var d = new Date(thisdate);
    var y = d.getFullYear();
    if (dropdown.options[dropdown.selectedIndex].value == "4 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 2;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "6 weeks") 
    {
    var dd = d.getDate() + 14;
    var mm = d.getMonth() + 2;
    if (dd > 30){dd = dd-30;  mm++;}
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "12 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 4;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
    if (dropdown.options[dropdown.selectedIndex].value == "24 weeks") 
    {
    var dd = d.getDate();
    var mm = d.getMonth() + 7;
    if (mm > 12){mm = mm-12;  y++;}
    field.value = mm + '/' + dd + '/' + y;
    }
 }

</SCRIPT>	


		
	</head>


	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">
			

					<%
					'Declare variables needed
					Dim strInsert
					Dim objRS
					Dim objRS1
					Dim objRS2
					Dim objRS3
					Dim adParamInput
					Dim objCmd
					Dim objCmd1
					Dim objCmd2
					Dim objCmd3
					Dim oConn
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
					
				    Dim sql
				    
					Function newstr(str)
					newstr = Replace(Replace(str, "'", "''"), CHR(34), "&quot;")
					End Function

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")
					
					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1

                    Dim UserRS
                    Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")
					FullAccess= UserRS("FullAccess")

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
			<tr>
				
				<td valign="top" width="597">

					<p>
					<table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
						<tr align="right">
						<td align="left" width="45%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("LastName")%>, <%=objRS2("FirstName")%></b></Font></td>
							<td align="left" width="15%">
							<Font color="#191995"  size=3>
								<b><%=objRS2("PatientType")%></b></Font></td>
							<td align="right" width="40%">
							<Font color="#191995"  size=3>
								<b>U<%=objRS2("HospitalNum")%>  DOB: <%=objRS2("DOB")%></b></Font></td>
							</tr>
					</table>
					<hr>
			<%


' *******************************************************************************************************
' * Step1: Display the Dialysis data of a selected patient
' *******************************************************************************************************
			'Set required variables
		    adCmdText = 1
			
	
			
		%>	
	
	                <font face="Arial Black">Current Prophylaxis Plan</font>
                    
                    <form action="Roadmap.asp?ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
                    
                    <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from dbo.ImmunoCMVProphylaxis RIGHT OUTER JOIN dbo.PatientDemographic ON dbo.ImmunoCMVProphylaxis.PatientID = dbo.PatientDemographic.PatientID Where (PatientDemographic.PatientID =" & Request.QueryString("ID")&")  order by LastProDate desc", oConn, 1, 3
					%>
                                  			
				
					 <hr color="#191995">
					 
					 <b><font color="#191995">CMV Prophylaxis</b></font>
					                     
        										        
					        <br />Per attending orders: 
					            <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings  ORDER BY Name", Oconn, 1, 3
									%>
								<select name="txtPerMDCMV">
								<option <%If objRS("PerMD")="" Then Response.Write "Selected"%>></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option <%If objRS("PerMD")=objRS3("Name") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
					        
					      <%Set objRS3 = Server.CreateObject("ADODB.Recordset")
		                    objRS3.Open "Select dbo.TxLClinical.LCMV, dbo.Transplants.PatientID From Transplants Join TxLClinical ON Transplants.TxID = TxLClinical.TxID where Transplants.PatientID=" & Request.QueryString("ID")&" order by TxDate desc " , oConn, 1, 3 %>  
					      <%Set objRS1 = Server.CreateObject("ADODB.Recordset")
		                    objRS1.Open "Select CMVAb From IDClinical where PatientID=" & Request.QueryString("ID")&"  " , oConn, 1, 3 %>  
					       <br />
					       <br />   
					        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						<tr>
							<td  width="25%" bgcolor="#dbdbdb">CMV Status:</td>
							<td width="25%" align="center">Donor <%if not objRS3.EOF then response.write objRS3("LCMV")%></td>
							<td width="50%" >Recipient <%if not objRS1.EOF then response.write objRS1("CMVAb")%></td>
						</tr>
						<tr></tr>
						<tr>
						    <td  bgcolor="#dbdbdb">Start date<font color="Red">*</font>:</td>
						    <td colspan="2"> <input type=text name=txtCMVProphyStartDate onBlur="validate_date(this,'Start Date')"  size=10  value="<%=objRS("CMVProphyStartDate")%>"></td>
						    
						</tr>    
						<tr><td></td>    
						    <td><Select name="txtCMVProphy">
											<Option value="None" <%If objRS("CMVProphy")="None" Then Response.Write "Selected"%>>None
											<Option value="Valgan" <%If objRS("CMVProphy")="Valgan" Then Response.Write "Selected"%>>Valgan
											<Option value="PET" <%If objRS("CMVProphy")="PET" Then Response.Write "Selected"%>>PET
											</Select></td>
							<td  >Duration <input type=text name="txtCMVProphyDuration" size=2  maxlength=50 value="<%=objRS("CMVProphyDuration")%>" /> days or End Date<input type=text name="txtCMVProphyEndDate" onBlur="validate_date(this,'End Date')" size=8  maxlength=50 value="<%=objRS("CMVProphyEndDate")%>" /></td>				
					   </tr>
					   <tr>
							<td ></td>
							<td  colspan="2">Comments: <br /><textarea rows=3 cols=55 name="txtCMVComments"><%=objRS("CMVComments")%></textarea></td>
						</tr>
						<tr><td colspan="3">
						<%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save CMV" >
								        <Input Type="reset" Value="Reset" >
						<%end if 
						objRS1.Close
					  Set objRS1 = Nothing 
					  objRS3.Close
					  Set objRS3 = Nothing
					  
					  objRS.Close
					  Set objRS = Nothing %>
        				</td></tr>
        				</table>
        				
        				 <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from dbo.ImmunoHSVProphylaxis RIGHT OUTER JOIN dbo.PatientDemographic ON dbo.ImmunoHSVProphylaxis.PatientID = dbo.PatientDemographic.PatientID Where (PatientDemographic.PatientID =" & Request.QueryString("ID")&")  order by LastProDate desc", oConn, 1, 3
					%>
                                  			
				
					 <hr color="#191995">
					 
					 <b><font color="#191995">HSV Prophylaxis</b></font>
					                     
        										        
					        <br />Per attending orders: 
					            <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings  ORDER BY Name", Oconn, 1, 3
									%>
								<select name="txtPerMDHSV">
								<option <%If objRS("PerMD")="" Then Response.Write "Selected"%>></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option <%If objRS("PerMD")=objRS3("Name") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
					        
					      
					       <br />   
					        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
						    <td  bgcolor="#dbdbdb">Start date<font color="Red">*</font>:</td>
						    <td colspan="2"> <input type=text name=txtHSVProphyStartDate onBlur="validate_date(this,'HSV Start Date')"  size=10  value="<%=objRS("HSVProphyStartDate")%>"></td>
						    
						</tr>
						<tr>
							<td >
							</td>
							 <td><Select name="txtHSVProphy">
											<Option value="None" <%If objRS("HSVProphy")="None" Then Response.Write "Selected"%>>None
											<Option value="Acyclovir" <%If objRS("HSVProphy")="Acyclovir" Then Response.Write "Selected"%>>Acyclovir
											</Select></td>
							<td >Duration <input type=text name=txtHSVProphyDuration size=2  maxlength=50  value=<%=objRS("HSVProphyDuration")%>> days or End Date<input type=text name="txtHSVProphyEndDate" onBlur="validate_date(this,'End Date')" size=8  maxlength=50 value="<%=objRS("HSVProphyEndDate")%>" /></td>	
						</tr>
						 <tr>
							<td ></td>
							<td  colspan="2">Comments: <br /><textarea rows=3 cols=55 name="txtHSVComments"><%=objRS("HSVComments")%></textarea></td>
						</tr>
						<tr><td colspan="3">
						<%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save HSV" >
								        <Input Type="reset" Value="Reset" >
						<%end if
						
					 	 objRS.Close
				    	  Set objRS = Nothing %>
        				</td></tr>	
        				
        				</table>
        				
        				
        				 <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from dbo.ImmunoFungalProphylaxis RIGHT OUTER JOIN dbo.PatientDemographic ON dbo.ImmunoFungalProphylaxis.PatientID = dbo.PatientDemographic.PatientID Where (PatientDemographic.PatientID =" & Request.QueryString("ID")&")  order by LastProDate desc", oConn, 1, 3
					%>
                                  			
				
					 <hr color="#191995">
					 
					 <b><font color="#191995">Fungal Prophylaxis</b></font>
					                     
        										        
					        <br />Per attending orders: 
					            <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings  ORDER BY Name", Oconn, 1, 3
									%>
								<select name="txtPerMDFungal">
								<option <%If objRS("PerMD")="" Then Response.Write "Selected"%>></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option <%If objRS("PerMD")=objRS3("Name") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
					        
					      
					       <br />   
					        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						
						<tr>
						    <td  bgcolor="#dbdbdb">Start date<font color="Red">*</font>:</td>
						    <td colspan="2"><input type=text name=txtFungalProphyStartDate onBlur="validate_date(this,'Fungal Start Date')"  size=10  value="<%=objRS("FungalProphyStartDate")%>"></td>
						    
						</tr>
						<tr>
							<td  ></td>
							<td><Select name="txtFungalProphy">
											<Option value="None" <%If objRS("FungalProphy")="None" Then Response.Write "Selected"%>>None
											<Option value="Fluconazole daily" <%If objRS("FungalProphy")="Fluconazole daily" Then Response.Write "Selected"%>>Fluconazole daily
											<Option value="Fluconazole weekly" <%If objRS("FungalProphy")="Fluconazole weekly" Then Response.Write "Selected"%>>Fluconazole weekly
											<Option value="Clotrimazole" <%If objRS("FungalProphy")="Clotrimazole" Then Response.Write "Selected"%>>Clotrimazole
											<Option value="Other" <%If objRS("FungalProphy")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
							<td></td>
							</tr>
						<tr>
							<td ></td>
							<td >Other: <input type=text name="txtFungalProphyOther" size=12  maxlength=50 <%If Len(objRS("FungalProphy"))>0 and objRS("FungalProphy")<>"None" and objRS("FungalProphy")<>"Fluconazole daily" and objRS("FungalProphy")<>"Fluconazole weekly" and objRS("FungalProphy")<>"Clotrimazole" Then Response.Write "value="&objRS("FungalProphy") %>></td>
							<td >Duration <input type=text name="txtFungalProphyDuration" size=2  maxlength=50 value="<%=objRS("FungalProphyDuration") %>"> days or End Date<input type=text name="txtFungalProphyEndDate" onBlur="validate_date(this,'End Date')" size=8  maxlength=50 value="<%=objRS("FungalProphyEndDate")%>" /></td>	
						</tr>
						 <tr>
							<td ></td>
							<td  colspan="2">Comments: <br /><textarea rows=3 cols=55 name="txtFungalComments"><%=objRS("FungalComments")%></textarea></td>
						</tr>
						<tr><td colspan="3">
						<%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save Fungal" >
								        <Input Type="reset" Value="Reset" >
						<%end if 
						 objRS.Close
				    	  Set objRS = Nothing %>
        				</td></tr>
						</table>
        				
        				 <%Set objRS = Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from dbo.ImmunoPCPProphylaxis RIGHT OUTER JOIN dbo.PatientDemographic ON dbo.ImmunoPCPProphylaxis.PatientID = dbo.PatientDemographic.PatientID Where (PatientDemographic.PatientID =" & Request.QueryString("ID")&")  order by LastProDate desc", oConn, 1, 3
					%>
                                  			
				
					 <hr color="#191995">
					 
					 <b><font color="#191995">PCP Prophylaxis</b></font>
					                     
        										        
					        <br />Per attending orders: 
					            <%Set objRS3 =  Server.CreateObject("ADODB.Recordset")
								objRS3.Open "Select Name, UPIN from Attendings  ORDER BY Name", Oconn, 1, 3
									%>
								<select name="txtPerMDPCP">
								<option <%If objRS("PerMD")="" Then Response.Write "Selected"%>></option>
								<%
								'Loop through the recordset adding each coordinators to the combo box
								Do While Not objRS3.EOF%>
								<option <%If objRS("PerMD")=objRS3("Name") Then Response.Write "Selected"%>>
								<%=objRS3("Name")%></option>
								<%
								objRS3.MoveNext
								Loop

								'Close and dereference database objects
								objRS3.Close
								Set objRS3 = Nothing

								%>
								</select>
					        
					      
					       <br />   
					        <Table border=0 cellpadding="0" cellspacing="0" width="100%">
						
						<tr>
						    <td  bgcolor="#dbdbdb">Start date<font color="Red">*</font>:</td>
						    <td colspan="2"><input type=text name=txtPCPProphyStartDate onBlur="validate_date(this,'PCP Start Date')"  size=10  value="<%=objRS("PCPProphyStartDate")%>"></td>
						    
						</tr>
						<tr>
							<td ></td>
							<td><Select name="txtPCPProphy">
											<Option value="None" <%If objRS("PCPProphy")="None" Then Response.Write "Selected"%>>None
											<Option value="Bactrim" <%If objRS("PCPProphy")="Bactrim" Then Response.Write "Selected"%>>Bactrim
											<Option value="Dapsone" <%If objRS("PCPProphy")="Dapsone" Then Response.Write "Selected"%>>Dapsone
											<Option value="Pentamidine" <%If objRS("PCPProphy")="Pentamidine" Then Response.Write "Selected"%>>Pentamidine
											<Option value="Atovaquone" <%If objRS("PCPProphy")="Atovaquone" Then Response.Write "Selected"%>>Atovaquone
											<Option value="Other" <%If objRS("PCPProphy")="Other" Then Response.Write "Selected"%>>Other
											</Select></td>
						      <td></td>  
							
							</tr>
						<tr>
							<td ></td>
							<td >Other: <input type=text name="txtPCPProphyOther" size=12  maxlength=50 <%If Len(objRS("PCPProphy"))>0 and objRS("PCPProphy")<>"None" and objRS("PCPProphy")<>"Bactrim" and objRS("PCPProphy")<>"Dapsone" and objRS("PCPProphy")<>"Pentamidine" and objRS("PCPProphy")<>"Atovaquone"  Then Response.Write "value="&objRS("PCPProphy") %>></td>
							<td >Duration <input type=text name="txtPCPProphyDuration" size=2  maxlength=50 value="<%=objRS("PCPProphyDuration") %>"> days or End Date<input type=text name="txtPCPProphyEndDate" onBlur="validate_date(this,'End Date')" size=8  maxlength=50 value="<%=objRS("PCPProphyEndDate")%>" /></td>	
						</tr>
						 <tr>
							<td ></td>
							<td  colspan="2">Comments: <br /><textarea rows=3 cols=55 name="txtPCPComments"><%=objRS("PCPComments")%></textarea></td>
						</tr>
					</Table>	
					
					<%
					   %>
				 
					
					<%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save PCP" >
								        <Input Type="reset" Value="Reset" >
					<%end if 
					objRS.Close
				    	  Set objRS = Nothing%>
					<hr />
					<%If FullAccess then %>
								        
								        <input type=submit name=btnSubmit value="Save All Prophylaxis Changes" >
								        <Input Type="reset" Value="Reset" >
						<%end if %>
        			</form>
        				 
					       
                  <%
				
				
					'Close and dereference database objects

					
				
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

