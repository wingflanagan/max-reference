<%Option Explicit%>
<!!!DOCTYPE HTML PUBLIC "-//W3C//DTD HTML 4.0//EN" "http://www.w3.org/TR/REC-html40/strict.dtd">
<html>

	<head>
		<meta http-equiv="content-type" content="text/html;charset=iso-8859-1">
		<meta name="generator" content="Adobe GoLive 4">
		<title>MAX Database</title>
		<link href="../stylesheets/enb.css" rel="styleSheet" type="text/css">



	</head>

	<body bgcolor="white" text="black" link="blue" vlink="red" marginwidth="0" marginheight="0" leftmargin="0" topmargin="0">
		<table border="0" cellpadding="0" cellspacing="0" width="100%">



	<SCRIPT LANGUAGE="JavaScript">
		function emptyvalidation(entered, alertbox)
				{
		// Emptyfield Validation by Henrik Petersen / NetKontoret
		// Explained at www.echoecho.com/jsforms.htm
		// Please do not remove this line and the two lines above.
		with (entered)
		{
		if (value==null || value=="")
		{if (alertbox!="") {alert(alertbox);} return false;}
		else {return true;}
		}
		}

		function formvalidation(thisform)
		{
		with (thisform)
		{
		if (emptyvalidation(txtNewVisitDate,"The Visit Date is empty")==false) {txtNewVisitDate.focus(); return false;};
		if (txtNewProgram.selectedIndex == 0) {alert('The Program is empty'); txtNewProgram.focus(); return false;};
		}
		}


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



	</SCRIPT>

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
					
					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Dim Username
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")
					Username = UserRS("UserName")

					adCmdStoredProc = 4
					adInteger = 3
					adParamInput = 1


					Set objCmd2 = Server.CreateObject("ADODB.command")
					Set objParm2 = Server.CreateObject("ADODB.Parameter")
					Set objRS2 = Server.CreateObject("ADODB.recordset")

					Set objCmd2.ActiveConnection = oConn
					objCmd2.CommandText = "qpagePatientInfoReferral"
					objCmd2.CommandType = adCmdStoredProc

					objParm2.Name = "IDReferral"
					objParm2.Type = adInteger
					objParm2.Direction = adParamInput
					objParm2.Value = Request.QueryString("Referral")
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
If objRS2("Organ")="Liver"  then
			If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtReviewDate"))>0 and Len(Request.Form("txtReviewedYN"))>0 Then
						

							'Start building the SQL string
							strInsert = "Insert into max_adm.PreTxDonorAcceptReview (ReferralID"
							strValues = "Values (" &CStr(Request.QueryString("Referral")) & " "

							strInsert = strInsert & ", ReviewDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtReviewDate"))&"' "
							
							strInsert = strInsert & ", ReviewBy"
							strValues = strValues &", '" & Cstr(Username)&"' "
							
							strInsert = strInsert & ", ReviewedYN"
							strValues = strValues &", '" & Cstr(Request.Form("txtReviewedYN"))&"' "

							strInsert = strInsert & ", AcceptSegmentalL"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptSegmentalL"))&"' "
							
							strInsert = strInsert & ", AcceptDCD"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptDCD"))&"' "
							
							strInsert = strInsert & ", AcceptHBcAb"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHBcAb"))&"' "
							
							strInsert = strInsert & ", AcceptHBNAT"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHBNAT"))&"' "
							
							strInsert = strInsert & ", AcceptHCAb"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHCAb"))&"' "
							
							strInsert = strInsert & ", AcceptHCNAT"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHCNAT"))&"' "
							
							strInsert = strInsert & ", AcceptSCV2"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptSCV2"))&"' "
							
							strInsert = strInsert & ", ReviewComment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtReviewComment")))&"' "
							
							
							
							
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

				Else
				
				response.write "<font color=red>The Review Date or Criteria Reviewed Y/N is missing, data cannot be saved</font>"									


						
				End If

			End If
			


					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc, ReviewID desc ", Oconn, 1, 3
						    
					%>
					
					<p>Donor Acceptance Criteria Review - Cadaveric Liver Transplant</p>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="150%">
                        <tr>
							<td width="10%"  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Criteria Reviewed <font color="Red">*</font></td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Segmental Liver </td>
							<td width="10%" bgcolor="#dbdbdb" align="center">DCD Donor</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HBV Core Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HBV NAT +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HCV Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HCV NAT +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">SCV-2 +</td>
							<td width="15%" bgcolor="#dbdbdb" >Comments</td>
							<td width="5%" bgcolor="#dbdbdb" ></td>
                        </tr>
						<form   action="DonorAcceptCriteria.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
					    	<%If not objRS.EOF then %>	
						    <TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
							
							<td align="center" ><font size="-2"><input type=radio name=txtReviewedYN value=Yes >Yes
								<input type=radio name=txtReviewedYN value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptSegmentalL value=Yes <% If objRS("AcceptSegmentalL")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptSegmentalL value=No <% If objRS("AcceptSegmentalL")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptDCD value=Yes <% If objRS("AcceptDCD")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptDCD value=No <% If objRS("AcceptDCD")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBcAb value=Yes <% If objRS("AcceptHBcAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptHBcAb value=No <% If objRS("AcceptHBcAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBNAT value=Yes <% If objRS("AcceptHBNAT")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptHBNAT value=No <% If objRS("AcceptHBNAT")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCAb value=Yes <% If objRS("AcceptHCAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptHCAb value=No <% If objRS("AcceptHCAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCNAT value=Yes <% If objRS("AcceptHCNAT")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptHCNAT value=No <% If objRS("AcceptHCNAT")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptSCV2 value=Yes <% If objRS("AcceptSCV2")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio name=txtAcceptSCV2 value=No <% If objRS("AcceptSCV2")="No" Then Response.Write "CHECKED"%>>No
							</td>
							
							
							<td><font size="-2"><textarea rows=2 cols=13 name=txtReviewComment ></textarea></td>
							<td>
							     <%If FullAccess then%>
							     <input type=submit name="btnSubmit" value="Save">
							      <%end if %>
							</td>
						</tr>
						<%else %>

						<TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
							
							<td align="center" ><font size="-2"><input type=radio name=txtReviewedYN value=Yes >Yes
								<input type=radio name=txtReviewedYN value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptSegmentalL value=Yes >Yes
								<input type=radio name=txtAcceptSegmentalL value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptDCD value=Yes >Yes
								<input type=radio name=txtAcceptDCD value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBcAb value=Yes >Yes
								<input type=radio name=txtAcceptHBcAb value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBNAT value=Yes >Yes
								<input type=radio name=txtAcceptHBNAT value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCAb value=Yes >Yes
								<input type=radio name=txtAcceptHCAb value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCNAT value=Yes >Yes
								<input type=radio name=txtAcceptHCNAT value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptSCV2 value=Yes >Yes
								<input type=radio name=txtAcceptSCV2 value=No >No
							</td>
							
							
							
							<td><font size="-2"><textarea rows=2 cols=13 name=txtReviewComment ></textarea></td>
							<td>
							     <%If FullAccess then%>
							     <input type=submit name="btnSubmit" value="Save">
							      <%end if %>
							</td>
						</tr>
						
						<%end if %>
						</form >
						<%Do While not objRS.EOF %>
						<TR>
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("ReviewedYN")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("ReviewedYN")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptSegmentalL")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("AcceptSegmentalL")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptDCD")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptDCD")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHBcAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHBcAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHBNAT")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHBNAT")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptHCAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHCAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHCNAT")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHCNAT")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptSCV2")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptSCV2")="No" Then Response.Write "CHECKED"%>>No
							</td>
							
							
							
							<td align="center"><font size="-2"><%=objRS("ReviewComment") %></td>
							<td></td>
						</tr>
						<%objRS.MoveNext
							Loop 
							
					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
			%>	
						
					    	
						
					</table>
					<br>
					<br />
					<hr color="#191995">
					
		<%If Request.Form("Action") = "LiveUpdate" Then
		
		    If Request.Form("btnSubmit") = "Save" Then

				'Set required variables
				adCmdText = 1

				    if Len(Request.Form("txtReviewDate"))>0 then	

							'Start building the SQL string
							strInsert = "Insert into max_adm.PreTxLiveDonorAcceptReview (ReferralID"
							strValues = "Values (" &CStr(Request.QueryString("Referral")) & " "

							strInsert = strInsert & ", ReviewDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtReviewDate"))&"' "
							
							strInsert = strInsert & ", ReviewBy"
							strValues = strValues &", '" & Cstr(Username)&"' "
							
							strInsert = strInsert & ", Interested"
							strValues = strValues &", '" & Cstr(Request.Form("txtInterested"))&"' "

							strInsert = strInsert & ", Age65"
							strValues = strValues &", '" & Cstr(Request.Form("txtAge65"))&"' "
							
							strInsert = strInsert & ", BMI35"
							strValues = strValues &", '" & Cstr(Request.Form("txtBMI35"))&"' "
							
							strInsert = strInsert & ", MELD25"
							strValues = strValues &", '" & Cstr(Request.Form("txtMELD25"))&"' "
							
							strInsert = strInsert & ", MainPortalVein"
							strValues = strValues &", '" & Cstr(Request.Form("txtMainPortalVein"))&"' "
							
							strInsert = strInsert & ", SMV"
							strValues = strValues &", '" & Cstr(Request.Form("txtSMV"))&"' "
							
							strInsert = strInsert & ", SplenicVein"
							strValues = strValues &", '" & Cstr(Request.Form("txtSplenicVein"))&"' "
							
							strInsert = strInsert & ", SuitableCandidate"
							strValues = strValues &", '" & Cstr(Request.Form("txtSuitableCandidate"))&"' "
							
							
							
							strInsert = strInsert & ", OpenAbdSurg"
							strValues = strValues &", '" & Cstr(Request.Form("txtOpenAbdSurg"))&"' "
							
														
							strInsert = strInsert & ", AcuteLFailure"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcuteLFailure"))&"' "
							
							strInsert = strInsert & ", RenalFailure"
							strValues = strValues &", '" & Cstr(Request.Form("txtRenalFailure"))&"' "
							
							
							
							strInsert = strInsert & ", HTN"
							strValues = strValues &", '" & Cstr(Request.Form("txtHTN"))&"' "
							
							strInsert = strInsert & ", ReviewComment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtReviewComment")))&"' "
							
							strInsert = strInsert & ", MDOpinion"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtMDOpinion")))&"' "
							
							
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

				Else
				
				response.write "<font color=red>The Review Date is missing, data cannot be saved</font>"									


						
				End If
				
				End If

			End If
			


					Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxLiveDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc", Oconn, 1, 3
						    
					%>
					
					<p>Living Liver Transplant - Suitability Evaluation<p>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="160%">
                            <tr>
							<td width="5%"  bgcolor="#dbdbdb" align="center">Review Date <font color="Red">*</font></td>
							<td width="12%" bgcolor="#dbdbdb" align="center">Patient interested in Live Liver Donor Transplant</td>
							<td width="28%" bgcolor="#dbdbdb" align="center">Step 1: Inclusion Criteria </td>
							<td width="30%" bgcolor="#dbdbdb" align="center">Step 2: Exclusion Criteria </td>
							<td width="10%" bgcolor="#dbdbdb"  align="center" >Provider/Comments</td>
							<td width="5%" bgcolor="#dbdbdb" ></td>
                            </tr>
						<form   action="DonorAcceptCriteria.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="LiveUpdate">
					    <%If not objRS.EOF and not Request.Form("btnSubmit") = "Create New review" then %>	
					        <tr>
					        <td>
							     <%If FullAccess then%>
							     <input type=submit name="btnSubmit" value="Create New review">
							      <%end if %>
							</td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							<td></td>
							</tr>
					    <%else %>	
						<TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
							
							<td align="center" ><font size="-2"><input type=radio name=txtInterested value=Yes >Yes
								<input type=radio name=txtInterested value=No >No
								<input type=radio name=txtInterested value=Unk >Unk
							</td>
							<td align="center" >
							    <table width="100%">
							        <tr>
							            <td align=left width="60%"><font size="-2">Age &le; 65 </font><br /><font size="-3">(older patient with good functional status may be considered on a case by case):</td>
							            <td align=left width="40%"><font size="-2"><input type=radio name=txtAge65 value=Yes >Yes
								            <input type=radio name=txtAge65 value=No >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">BMI &le; 35:</td>
							            <td align=left><font size="-2"><input type=radio name=txtBMI35 value=Yes >Yes
								            <input type=radio name=txtBMI35 value=No >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">MELD-Na &le; 25:</td>
							            <td align=left><font size="-2"><input type=radio name=txtMELD25 value=Yes >Yes
								            <input type=radio name=txtMELD25 value=No >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent main portal vein:</td>
							            <td align=left><font size="-2"><input type=radio name=txtMainPortalVein value=Yes >Yes
								            <input type=radio name=txtMainPortalVein value=No >No
								            <input type=radio name=txtMainPortalVein value=Unk >Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent SMV:</td>
							            <td align=left><font size="-2"><input type=radio name=txtSMV value=Yes >Yes
								            <input type=radio name=txtSMV value=No >No
								            <input type=radio name=txtSMV value=Unk >Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent splenic vein:</td>
							            <td align=left><font size="-2"><input type=radio name=txtSplenicVein value=Yes >Yes
								            <input type=radio name=txtSplenicVein value=No >No
								            <input type=radio name=txtSplenicVein value=Unk >Unk</td>
							        </tr>
							       
							        <tr>
							            <td align=left width="60%"><font size="-2">Otherwise suitable candidate<br />for liver transplant from medical/psychosocial perspectives:</font></td>
							            <td align=left width="40%"><font size="-2"><input type=radio name=txtSuitableCandidate value=Yes >Yes
								            <input type=radio name=txtSuitableCandidate value=No >No
								            <input type=radio name=txtSuitableCandidate value=Unk >Unk
								            </td>
							        </tr>
							        
							    </table>
							
							</td>
							<td align="center" >
							     <table width="100%">
							        <tr>
							            <td  width="60%" align=left><font size="-2">History of open upper abdominal surgery <br />Exception: lap chole, lap RFA, and lap fundoplication <b>are acceptable</b>:</td>
							            <td  width="40%" align=left><font size="-2"><input type=radio name=txtOpenAbdSurg value=Yes >Yes
								            <input type=radio name=txtOpenAbdSurg value=No >No
								            </td>
							        </tr>
							       
							        <tr>
							            <td align=left><font size="-2">Acute liver failure:</td>
							            <td align=left><font size="-2"><input type=radio name=txtAcuteLFailure value=Yes >Yes
								            <input type=radio name=txtAcuteLFailure value=No >No
								            </td>
							        </tr>
							         <tr>
							            <td align=left><font size="-2">Dialysis-dependent Renal Failure <br />(defined as: need for acute or chronic dialysis; and/or being considered for combined liver-kidney transplant):</td>
							            <td align=left><font size="-2"><input type=radio name=txtRenalFailure value=Yes >Yes
								            <input type=radio name=txtRenalFailure value=No >No
								            </td>
							        </tr>
							        
							         <tr>
							            <td align=left><font size="-2">Severe portopulmonary hypertension <br />that qualifies the patient for portopulmonary MELD exception points:</td>
							            <td align=left><font size="-2"><input type=radio name=txtHTN value=Yes >Yes
								            <input type=radio name=txtHTN value=No >No
								            <input type=radio name=txtHTN value=Unk >Unk
								            </td>
							        </tr>
							        
							        							        
							    </table>
							</td>
												
							<td><font size="-2">
							<Select name=txtMDOpinion >
											<Option >
											<Option >Arrange LDLT discussion with surgeon
											<Option >Not suitable LDLT recipient
											<Option >Discuss in SC as to whether to proceed
											</Select>
							<textarea rows=5 cols=25 name=txtReviewComment ></textarea></td>
							<td>
							     <%If FullAccess then%>
							     <input type=submit name="btnSubmit" value="Save">
							      <%end if %>
							</td>
						</tr>
						
					    <%end if %>
						</form >
						
					
						<%Do While not objRS.EOF %>
						<TR>
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("Interested")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("Interested")="No" Then Response.Write "CHECKED"%>>No
								<input type=radio  <% If objRS("Interested")="Unk" Then Response.Write "CHECKED"%>>Unk
							</td>
							<td align="center" >
							    <table width="100%">
							        <tr>
							            <td align=left width="60%"><font size="-2">Age &le; 65 </font><br /><font size="-3">(older patient with good functional status may be considered on a case by case):</td>
							            <td align=left width="40%"><font size="-2"><input type=radio <% If objRS("Age65")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("Age65")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">BMI &le; 35:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("BMI35")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("BMI35")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">MELD-Na &le; 25:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("MELD25")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("MELD25")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent main portal vein:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("MainPortalVein")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("MainPortalVein")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("MainPortalVein")="Unk" Then Response.Write "CHECKED"%> >Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent SMV:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("SMV")="Yes" Then Response.Write "CHECKED"%>>Yes
								            <input type=radio <% If objRS("SMV")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("SMV")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							        </tr>
							        <tr>
							            <td align=left><font size="-2">Patent splenic vein:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("SplenicVein")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("SplenicVein")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("SplenicVein")="Unk" Then Response.Write "CHECKED"%>>Unk</td>
							        </tr>
							       
							        <tr>
							            <td align=left width="60%"><font size="-2">Otherwise suitable candidate<br />for liver transplant from medical/psychosocial perspectives:</font></td>
							            <td align=left width="40%"><font size="-2"><input type=radio <% If objRS("SuitableCandidate")="Yes" Then Response.Write "CHECKED"%>>Yes
								            <input type=radio <% If objRS("SuitableCandidate")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("SuitableCandidate")="Unk" Then Response.Write "CHECKED"%> >Unk
								            </td>
							        </tr>
							        
							    </table>
							
							</td>
							<td align="center" >
							     <table width="100%">
							        <tr>
							            <td  width="60%" align=left><font size="-2">History of open upper abdominal surgery <br />Exception: lap chole, lap RFA, and lap fundoplication <b>are acceptable</b>:</td>
							            <td  width="40%" align=left><font size="-2"><input type=radio  <% If objRS("OpenAbdSurg")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("OpenAbdSurg")="No" Then Response.Write "CHECKED"%>  >No
								            </td>
							        </tr>
							       
							        <tr>
							            <td align=left><font size="-2">Acute liver failure:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("AcuteLFailure")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("AcuteLFailure")="No" Then Response.Write "CHECKED"%>  >No
								            </td>
							        </tr>
							         <tr>
							            <td align=left><font size="-2">Dialysis-dependent Renal Failure <br />(defined as: need for acute or chronic dialysis; and/or being considered for combined liver-kidney transplant):</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("RenalFailure")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("RenalFailure")="No" Then Response.Write "CHECKED"%> >No
								            </td>
							        </tr>
							        
							         <tr>
							            <td align=left><font size="-2">Severe portopulmonary hypertension <br />that qualifies the patient for portopulmonary MELD exception points:</td>
							            <td align=left><font size="-2"><input type=radio <% If objRS("HTN")="Yes" Then Response.Write "CHECKED"%> >Yes
								            <input type=radio <% If objRS("HTN")="No" Then Response.Write "CHECKED"%> >No
								            <input type=radio <% If objRS("HTN")="Unk" Then Response.Write "CHECKED"%> >Unk
								            </td>
							        </tr>
							         
							        							        
							    </table>
							</td>
												
							<td align="center"><font size="-2"><%=objRS("MDOpinion") %><br><%=objRS("ReviewComment") %></td>
							<td></td>
						</tr>
						
						
						<%objRS.MoveNext
							Loop 
							
					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
			%>	
						
					    	
						
					</table>
					<br>
					<form  target="report" action="DonorAcceptCriteriaPrintout.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
					<input type=submit name=btnSubmit value="Clinic Printout" ></form>
					<br />
					<hr color="#191995">
					
					
				<%	If Request.Form("Action") = "FSUpdate" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtReviewDate"))>0 and Len(Request.Form("txtFunctionStatus"))>0 Then
						

							'Start building the SQL string
							strInsert = "Insert into max_adm.PreTxFunctStatusReview (PatientID"
							strValues = "Values (" &CStr(Request.QueryString("ID")) & " "

							strInsert = strInsert & ", ReviewDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtReviewDate"))&"' "
							
							strInsert = strInsert & ", FunctionStatus"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtFunctionStatus")))&"' "

														
							strInsert = strInsert & ", ReviewComment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtReviewComment")))&"' "
							
							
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

				Else
				
				response.write "<font color=red>The Review Date or Functional Status is missing, data cannot be saved</font>"									


						
				End If

			End If
			
			
			Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxFunctStatusReview where PatientID='"&Request.QueryString("ID")&"'  order by ReviewDate desc", Oconn, 1, 3
					%>
            
            
         
					
					<p>Functional Status Review</p>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
                
							<td width="10%"  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
							<td width="70%" bgcolor="#dbdbdb" align="center">Functional Status <font color="Red">*</font></td>
							<td width="15%" bgcolor="#dbdbdb" >Comments</td>
							<td width="5%" bgcolor="#dbdbdb" ></td>

						<form   action="DonorAcceptCriteria.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="FSUpdate">
							
							<TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=9></TD>
							
							
							<td><font size="-2"><Select name=txtFunctionStatus >
											<Option >
											<Option >100%-Normal, no complaints, no evidence of disease
											<Option >90%-Able to carry on normal activity: minor symptoms of disease
											<Option >80%-Normal activity with effort: some symptoms of disease
											<Option >70%-Cares for self: unable to carry on normal activity or active work
											<Option >60%-Requires occasional assistance but is able to care for needs
											<Option >50%-Requires considerable assistance and frequent medical care
											<Option >40%-Disabled: requires special care and assistance
											<Option >30%-Severely disabled: hospitalization is indicated, death not imminent
											<Option >20%-Very sick, hospitalization necessary: active treatment necessary
											<Option >10%-Moribund, fatal processes progressing rapidly
											<Option >Unknown
											</Select>
							</td>
							<td><font size="-2"><textarea rows=2 cols=13 name=txtReviewComment ></textarea></td>
							<td>
							     <%If FullAccess then%>
							     <input type=submit name="btnSubmit" value="Save">
							      <%end if %>
							</td>
						</tr>
						
					
						</form >
						<%Do While not objRS.EOF %>
						<TR>
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							
							<td  ><%=objRS("FunctionStatus") %>
							</td>
							
							<td align="center"><font size="-2"><%=objRS("ReviewComment") %></td>
							<td></td>
						</tr>
						
						<%objRS.MoveNext
							Loop 

				'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing%>
					</table>
					<hR />
					<br />
					<i>Reference: Karnofsky Performance Status Scale Definitions Rating Criteria</i>
					<Table border=1 cellpadding="0" cellspacing="0" width="100%">
					<tr>
					<td width="40%">Able to carry on normal activity and to work; no special care needed.</td>
					<td width="60%">100%-Normal, no complaints, no evidence of disease
					<br />90%-Able to carry on normal activity: minor symptoms of disease
					<br />80%-Normal activity with effort: some symptoms of disease</td>
					</tr>
					<tr>
					<td>Unable to work; able to live at home and care for most personal needs; varying amount of assistance needed.</td>
					<td>70%-Cares for self: unable to carry on normal activity or active work
					<br />60%-Requires occasional assistance but is able to care for needs
					<br />50%-Requires considerable assistance and frequent medical care</td>
					</tr>
					<tr>
					<td>Unable to care for self; requires equicalent of institutional or hospital care; disease may be progressing rapidly.</td>
					<td>40%-Disabled: requires special care and assistance
					<br />30%-Severely disabled: hospitalization is indicated, death not imminent
					<br />20%-Very sick, hospitalization necessary: active treatment necessary
					<br />10%-Moribund, fatal processes progressing rapidly</td>
					</tr>
					</Table>
					
			
	<%Elseif objRS2("Organ")="Intestine" then
	response.write "Screen not available for Intestine Program"
	Else 
	
	    If Request.Form("Action") = "Update" Then

				'Set required variables
				adCmdText = 1

				If Len(Request.Form("txtReviewDate"))>0 Then
						

							'Start building the SQL string
							strInsert = "Insert into max_adm.PreTxDonorAcceptReview (ReferralID"
							strValues = "Values (" &CStr(Request.QueryString("Referral")) & " "

							strInsert = strInsert & ", ReviewDate"
							strValues = strValues &", '" & Cstr(Request.Form("txtReviewDate"))&"' "
							
							strInsert = strInsert & ", ReviewBy"
							strValues = strValues &", '" & Cstr(Username)&"' "
							
							strInsert = strInsert & ", AcceptEnblocK"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptEnblocK"))&"' "
							
							strInsert = strInsert & ", AcceptDCD"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptDCD"))&"' "
							
							strInsert = strInsert & ", AcceptHBcAb"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHBcAb"))&"' "
							
							strInsert = strInsert & ", AcceptKDPI85"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptKDPI85"))&"' "
							
							strInsert = strInsert & ", AcceptHCAb"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHCAb"))&"' "
							
							strInsert = strInsert & ", AcceptA2B"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptA2B"))&"' "
							
							strInsert = strInsert & ", AcceptHighRisk"
							strValues = strValues &", '" & Cstr(Request.Form("txtAcceptHighRisk"))&"' "
							
							strInsert = strInsert & ", ReviewComment"
							strValues = strValues &", '" & Cstr(newstr(Request.Form("txtReviewComment")))&"' "
							
							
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

				Else
				
				response.write "<font color=red>The Review Date is missing, data cannot be saved</font>"									


						
				End If

			End If%>
			
			 <%Set objRS1 =  Server.CreateObject("ADODB.Recordset")
				objRS1.Open "Select ECDEligible, NotifyHRiskDonorFormBy, NotifyHRiskDonorForm,NotifyExpandFormBy, NotifyExpandForm, NotifyKDPI85KDonorForm, NotifyKDPI85KDonorFormBy,NotifyA2KDonorFormBy,NotifyA2KDonorForm from PreTxClinical where ReferralID='"&Request.QueryString("Referral")&"' ", Oconn, 1, 3
						    
					%>
			
			<center><b><font face="Arial Black" ><font size="+1">Kidney/Pancreas Transplant  </font></font></b></center>
			
			
			 <% If Len(objRS1("ECDEligible"))>0 Then %>
			<p><b><font face="Arial Black" >Eligibility</font></b></p>
			KDPI>85% Eligible: <% If objRS1("ECDEligible")=True Then Response.Write "Yes"%><% If objRS1("ECDEligible")=False Then Response.Write "No"%>
			<%end if %>
			<br />
			<br />
					<hr color="#191995">
	
	            <%Set objRS =  Server.CreateObject("ADODB.Recordset")
					objRS.Open "Select * from max_adm.PreTxDonorAcceptReview where ReferralID='"&Request.QueryString("Referral")&"'  order by ReviewDate desc, ReviewID desc ", Oconn, 1, 3
						    
					%>
					
					<p><b><font face="Arial Black" >Donor Acceptance Criteria Review</font></b></p>
					
					<Table border=1 cellpadding="0" cellspacing="0" width="160%">
                
							<td width="5%"  bgcolor="#dbdbdb" align="center">Date <font color="Red">*</font></td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Entered By </td>
							<td width="10%" bgcolor="#dbdbdb" align="center">PHS Increased risk </td>
							<td width="10%" bgcolor="#dbdbdb" align="center">DCD Donor</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HBV Core Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">HCV Ab +</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">KDPI>85</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">Enbloc kidney</td>
							<td width="10%" bgcolor="#dbdbdb" align="center">A2/A2B Donor</td>
							<td width="10%" bgcolor="#dbdbdb" >Comments</td>
							<td width="5%" bgcolor="#dbdbdb" ></td>

						<form   action="DonorAcceptCriteria.asp?Referral=<%=Request.QueryString("Referral")%>&ID=<%=Request.QueryString("ID")%>" method=post name=frmDisplay>
							<input type="hidden" name="Action" value="Update">
							
						<TR>
							<TD align="center"><input type=text name=txtReviewDate onBlur="validate_date(this,'Review Date')" maxlength=10  size=7></TD>
							<td></td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHighRisk value=Yes >Yes
								<input type=radio name=txtAcceptHighRisk value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptDCD value=Yes >Yes
								<input type=radio name=txtAcceptDCD value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHBcAb value=Yes >Yes
								<input type=radio name=txtAcceptHBcAb value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptHCAb value=Yes >Yes
								<input type=radio name=txtAcceptHCAb value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptKDPI85 value=Yes >Yes
								<input type=radio name=txtAcceptKDPI85 value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptEnblocK value=Yes >Yes
								<input type=radio name=txtAcceptEnblocK value=No >No
							</td>
							<td align="center" ><font size="-2"><input type=radio name=txtAcceptA2B value=Yes >Yes
								<input type=radio name=txtAcceptA2B value=No >No
							</td>
							<td><font size="-2"><textarea rows=2 cols=13 name=txtReviewComment ></textarea></td>
							<td>
							     <%If FullAccess then%>
							     <input type=submit name="btnSubmit" value="Save">
							      <%end if %>
							</td>
						</tr>	
						</form >
						<%Do While not objRS.EOF %>
						<TR>
							<TD align="center"><%=objRS("ReviewDate")%></TD>
							<TD align="center"><font size="-2"><%=objRS("ReviewBy")%></TD>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptHighRisk")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio  <% If objRS("AcceptHighRisk")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptDCD")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptDCD")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptHBcAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHBcAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio <% If objRS("AcceptHCAb")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptHCAb")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptKDPI85")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptKDPI85")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptEnblocK")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptEnblocK")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center" ><font size="-2"><input type=radio  <% If objRS("AcceptA2B")="Yes" Then Response.Write "CHECKED"%>>Yes
								<input type=radio <% If objRS("AcceptA2B")="No" Then Response.Write "CHECKED"%>>No
							</td>
							<td align="center"><font size="-2"><%=objRS("ReviewComment") %></td>
							<td></td>
						</tr>
						<%objRS.MoveNext
							Loop 
							
					'Close and dereference database objects
					objRS.Close
					Set objRS = Nothing
					
					
			%>	
						
					    	
						
					</table>	
					<br />
					<hr color="#191995">
					
					<p><b><font face="Arial Black" >Signed Consent/Acknowledgement Forms</font></b></p>
			
			        <%if objRS1("NotifyHRiskDonorForm") then%>
			        <font face=Wingdings size=+1>ü</font>High Risk Donor Acknowledgement Form  <%if Len(objRS1("NotifyHRiskDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS1("NotifyHRiskDonorFormBy")&")</i></font>"%>
					<%end If %>
			        
			        <%if objRS1("NotifyExpandForm") then%>
			        <br><font face=Wingdings size=+1>ü</font>Expanded Donor Consent Form  <%if Len(objRS1("NotifyExpandFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS1("NotifyExpandFormBy")&")</i></font>"%>
					<%end If %>
					
					<%if objRS1("NotifyKDPI85KDonorForm") then%>
			        <br><font face=Wingdings size=+1>ü</font>KDPI>85% Donor Consent Form  <%if Len(objRS1("NotifyKDPI85KDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS1("NotifyKDPI85KDonorFormBy")&")</i></font>"%>
					<%end If %>
					
					<%if objRS1("NotifyA2KDonorForm") then%>
			        <br><font face=Wingdings size=+1>ü</font>A2/A2B Kidney Donor Acknowledgement Form  <%if Len(objRS1("NotifyA2KDonorFormBy"))>0 then response.Write "<font size=-2><i>(by "&objRS1("NotifyA2KDonorFormBy")&")</i></font>"%>
					<%end If %>
			        
		<%	objRS1.Close
			Set objRS1= Nothing				
	End If		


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

