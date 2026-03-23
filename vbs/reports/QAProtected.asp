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

</SCRIPT>


	</head>

	<body bgcolor=white>
		<table border="0" cellpadding="0" cellspacing="0">



					<%
					Dim oConn
					Dim adCmdStoredProc
					Dim adInteger
					Dim adParamInput
					Dim adCmdText
					Dim objCmd2
					Dim objRS4
					Dim objCmd
					Dim objParm2
					Dim ObjRS2
					Dim objRSNurse
					Dim objParm
					Dim ObjRS
					Dim Counter

					Set oConn = Server.CreateObject("ADODB.connection")
					oConn.open Session("conn_max")

					'Verify user access rights
					Dim UserRS
					Dim FullAccess
					Set UserRS=Server.CreateObject("ADODB.recordset")
					Set UserRS = oConn.Execute("SELECT * FROM Users WHERE UserLogin = '" &Session("user_id")& "'")

					FullAccess= UserRS("FullAccess")

					UserRS.Close
					Set UserRS=Nothing
					%>
			<tr>

				<td valign="top" width="597">

				  <table border="0" cellpadding="0" cellspacing="0" width="100%" bgcolor="#dbdbdb" >
					<tr>
						<td align = "center"><font color="#191995" size=3><b>Kidney/Pancreas Program</b></font></td>
					</tr>
					</table>

		<table border=0 cellpadding="0" cellspacing="0" width="100%">


						<tr>
							<td colspan="4"><font face="Arial Black">K/KP Post-Transplant Adverse Event Review</font></td>
						</tr>
							<td  align="left" colspan="4">

							<table border=1 cellpadding="0" cellspacing="0" width="70%">
							    <tr bgcolor="#dbdbdb">
							        <td ><font size="-2">Patient Name</td>
							        <td align="center"><font size="-2">Tx Date</font></td>
							        <td align="center"><font size="-2">Graft Loss Date</font></td>
							        <td align="center"><font size="-2">GL Within</font></td>
							        <td align="center"><font size="-2">Death Date</font></td>
							        <td align="center"><font size="-2">Death Within</font></td>
							    </tr>
							    <% Set objRS2 =  Server.CreateObject("ADODB.Recordset")
				            	objRS2.Open "Select TxID, EventID,	 Lastname, Firstname, TxDate, Failure, DeathDate, EventDate from max_adm.listKPEventReview order by TxDate", oConn, 1, 3
			                    Do While Not objRS2.EOF%>
							    <tr>
							        <td ><font size="-2"><a target=report href=KTxEventReviewForm.asp?Tx=<%=objRS2("TxID")%>&Event=<%=objRS2("EventID")%>><%=objRS2("Lastname")&", "&objRS2("Firstname") %></a> </td>
							        <td align="center"><font size="-2"><%=objRS2("TxDate")%></font></td>
							        <td align="center"><font size="-2"><%=objRS2("Failure")%></font></td>
							        <td align="center"><font size="-2">
							        <%if Len(objRS2("Failure"))>0  then
							             if datediff("d",objRS2("TxDate"),objRS2("Failure"))<365 then 
							                response.write "1 year" 
							              elseif  datediff("d",objRS2("TxDate"),objRS2("Failure"))>1096 then 
							                 response.write "" 
							              else 
							              response.write "3 years"
							              End If
							          Elseif Len(objRS2("DeathDate"))>0  then 
							            if datediff("d",objRS2("TxDate"),objRS2("DeathDate"))<365 then 
							                response.write "1 year" 
							              elseif  datediff("d",objRS2("TxDate"),objRS2("DeathDate"))>1096 then 
							                 response.write "" 
							              else 
							              response.write "3 years"
							              End If
							          End if
							          %>
							          </font></td>
							        <td align="center"><font size="-2"><%=objRS2("DeathDate")%></font></td>
							        <td align="center"><font size="-2"><%if Len(objRS2("DeathDate"))>0  then if datediff("d",objRS2("TxDate"),objRS2("DeathDate"))<365 then response.write "1 year" else if datediff("d",objRS2("TxDate"),objRS2("DeathDate"))>1096 then response.write "" else response.write "3 years"%></font></td>
							        
							    </tr>
							    <%objRS2.MoveNext
							    Loop
							    objRS2.Close
					            Set objRS2 = Nothing%>

							</table>
							</td>

						</tr>
						<tr><td colspan="4"><br /><a href="QCS_Reporting.pdf" target="_blank">QCS Reporting Form</a><br /><br /></td></tr>
						<tr bgcolor="#dbdbdb"><form target=_top action="<%=Session("max2Url")%>/default.aspx?tab=inpat&page=KPMonthyOutcome.aspx"  method=post name=frmDisplay>
							<td ><font face="Arial Black">Kidney Transplants Outcome</font></td>
							<td  align="center" colspan="2"></td>
							<td>
							<%If FullAccess then%>
							<input type=submit name=btnSubmit value="View" ID="Submit7">
							<%end If%>
							</form></td>
						<tr><td colspan="4">--------------------------------------------------------------------------------------------------------------------------</td></tr>

					</table>


	<b><font size=4>CMS Transplant Survey Requested Lists</font></b>
				<hr />
			<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table1">
			<tr><form target="report" action="listCMSWaitingLists.asp" method=post name=frmDisplay ID="Form1">
							<td><font face="Arial Black">#1 Current Active Waiting Patients</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan >
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option value=Kidney&Pancreas>K&P
											<Option>Pancreas
											</Select>

						</td>
							<td><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listCMSDelisted.asp" method=post name=frmDisplay ID="Form2">
							<td><font face="Arial Black">#2 Patients Delisted (Reason of death or transplant)</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan ID="Select1">
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option value=Kidney&Pancreas>K&P
											<Option>Pancreas
											</Select>

						</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit1"></form></td>
						</tr>
						<tr><form target="report" action="listCMSDelistedOther.asp" method=post name=frmDisplay ID="Form3">
							<td><font face="Arial Black">#3 Patients Delisted (other reasons)</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan ID="Select2">
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option value=Kidney&Pancreas>K&P
											<Option>Pancreas
											</Select>

						</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit2"></form></td>
						</tr>
						<tr><form target="report" action="listCMSEvalNotListed.asp" method=post name=frmDisplay ID="Form10">
							<td><font face="Arial Black">#4 Evaluated but not Listed Patients</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan ID="Select7">
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option>Pancreas
											<Option value=Kidney&Pancreas>K&P
											</Select>

						</td>
							<td><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listCMSTransplanted.asp" method=post name=frmDisplay ID="Form4">
							<td><font face="Arial Black">#5 Patients Transplanted</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan ID="Select3">
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option>Pancreas
											<Option value=Kidney&Pancreas>K&P
											</Select>

						</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit3"></form></td>
						</tr>
						<tr><form target="report" action="listCMSLivingDonors.asp" method=post name=frmDisplay ID="Form5">
							<td ><font face="Arial Black">#6 Living Donors</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan ID="Select4">
											<Option>
											<Option>Liver
											<Option>Kidney
											</Select>

						</td>
							<td><input type=submit name=btnSubmit value="View" ></form></td>
						</tr>
						<tr><form target="report" action="listCMSInpatients.asp" method=post name=frmDisplay ID="Form6">
							<td ><font face="Arial Black">#7 Current Inpatients</font></td>
							<td  align="center" colspan="2">
							Organ:<Select name=txtOrgan ID="Select8">
											<Option>
											<Option>Liver
											<Option value=Kidney/Pancreas>Kidney
											</Select></td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit4"></form></td>
						</tr>
						<tr><form target="report" action="../common/listCMSFollowups.asp" method=post name=frmDisplay ID="Form9">
							<td ><font face="Arial Black">#8 Follow-up Visits</font></td>
							<td colspan="2" align="center">
								Organ:<Select name=txtOrgan ID="Select5">
											<Option>
											<Option>Liver
											<Option>Kidney
											<Option>Pancreas
											<Option value=Kidney&Pancreas>K&P
											<Option>Living Donor
											</Select>

						    </td>
					    	<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
						</tr>
						</table>
						<hr />
						<b><font size=4>Monitoring Regulatory for CMS</font></b>
						<hr />
						<table border=0 cellpadding="0" cellspacing="0" width="100%" ID="Table2">
						<tr><form target="report" action="listCMSAcknowAudit.asp" method=post name=frmDisplay ID="Form7">
							<td ><font face="Arial Black">Weekly Patient Acknowledgement Audit Tool</font></td>
							<td  align="center" colspan="2">
								seen between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>	</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit5"></form></td>
						</tr>
						<tr><form target="report" action="listCMSFinForms.asp" method=post name=frmDisplay ID="Form8">
							<td><font face="Arial Black">Financial Form Sent to Patients</font></td>
							<td colspan="2" align="center">
								Program:<Select name=txtTeam ID="Select6">
											<Option>
											<Option>Liver
											<Option>KP
											<Option>Lung
											<Option >Heart
											</Select>
								<br />between: date <input type=text name=txtStart size=9 onBlur="validate_date(this,'Date')" maxlength=10>
							and date <input type=text name=txtEnd size=9 onBlur="validate_date(this,'Date')" maxlength=10>

						</td>
							<td><input type=submit name=btnSubmit value="View" ID="Submit6"></form></td>
						</tr>
					</table>
		<%
					oConn.Close
					Set oConn = Nothing%>
					</td>
			</tr>
		</table>
	</body>

</html>

