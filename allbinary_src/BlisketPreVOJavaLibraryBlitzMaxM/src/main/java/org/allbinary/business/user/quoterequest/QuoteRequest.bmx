' Generated Code Do Not Modify
' package org.allbinary.business.user.quoterequest
' juses LogUtil CommonStrings QuoteRequestData QuoteRequestIdGenerator LogConfigTypes LogConfigTypeFactory HttpServletRequest Exception UserData HashMap JBoolean AbSqlData StringMaker BasicArrayListD BasicArrayList Calendar JLong StdUtil EntryData StringUtil

Type QuoteRequest Extends JObject
    Field logUtil_t:LogUtil
    Field commonStrings_t:CommonStrings
    Field id_QuoteRequest:String
    Field userName_QuoteRequest:String
    Field projectInfo_QuoteRequest:String
    Field userComments_QuoteRequest:String
    Field budget_QuoteRequest:String
    Field timeFrame_QuoteRequest:String
    Field comments_QuoteRequest:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_QuoteRequest()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.commonStrings_t = CommonStrings_S.getInstance()
    End Method
    

    Method jinit_QuoteRequest:QuoteRequest(userName:String, request:HttpServletRequest)
        Self.jfields_QuoteRequest()
        Local quoteRequestData_l:QuoteRequestData = QuoteRequestData_S.getInstance()
        Self.id_QuoteRequest = New QuoteRequestIdGenerator.jinit_QuoteRequestIdGenerator().getNext()
        Self.setUserName(userName)
        Self.setProjectInfo(String(request.getParameter(quoteRequestData_l.PROJECT_INFO)))
        Self.setUserComments(String(request.getParameter(quoteRequestData_l.CUSTOMER_COMMENTS)))
        Self.setBudget(String(request.getParameter(quoteRequestData_l.BUDGET)))
        Self.setTimeFrame(String(request.getParameter(quoteRequestData_l.TIMEFRAME)))
        Self.setComments(String(request.getParameter(quoteRequestData_l.COMMENTS)))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
            Self.logUtil_t.putF("Created with: " + JR.str(Self.toHashMap()), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method jinit_QuoteRequest:QuoteRequest(hashMap_l:HashMap)
        Self.jfields_QuoteRequest()
        Local quoteRequestData_l:QuoteRequestData = QuoteRequestData_S.getInstance()
        Self.id_QuoteRequest = String(hashMap_l.get(quoteRequestData_l.ID))
        Self.setUserName(String(hashMap_l.get(UserData_S.jc().USERNAME)))
        Self.setProjectInfo(String(hashMap_l.get(quoteRequestData_l.PROJECT_INFO)))
        Self.setUserComments(String(hashMap_l.get(quoteRequestData_l.CUSTOMER_COMMENTS)))
        Self.setBudget(String(hashMap_l.get(quoteRequestData_l.BUDGET)))
        Self.setTimeFrame(String(hashMap_l.get(quoteRequestData_l.TIMEFRAME)))
        Self.setComments(String(hashMap_l.get(quoteRequestData_l.COMMENTS)))
        If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
            Self.logUtil_t.putF("Created with: " + JR.str(Self.toHashMap()), Self, Self.commonStrings_t.CONSTRUCTOR)
        End If
        Return Self
    End Method
    

    Method isValid:JBoolean()
        Try
            Local valid:JBoolean = JBoolean_S.jc().TRUE_
            If ((Self.userName_QuoteRequest = Null) Or ((Self.userName_QuoteRequest).Length < 4)) Or ((Self.userName_QuoteRequest).Length > 250) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If ((Self.projectInfo_QuoteRequest = Null) Or ((Self.projectInfo_QuoteRequest).Length < 0)) Or ((Self.projectInfo_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If ((Self.userComments_QuoteRequest = Null) Or ((Self.userComments_QuoteRequest).Length < 0)) Or ((Self.userComments_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If ((Self.budget_QuoteRequest = Null) Or ((Self.budget_QuoteRequest).Length < 0)) Or ((Self.budget_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If ((Self.timeFrame_QuoteRequest = Null) Or ((Self.timeFrame_QuoteRequest).Length < 0)) Or ((Self.timeFrame_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            If ((Self.comments_QuoteRequest = Null) Or ((Self.comments_QuoteRequest).Length < 0)) Or ((Self.comments_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                valid = JBoolean_S.jc().FALSE_
            End If
            Return valid
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to validate form", Self, Self.commonStrings_t.IS_VALID, e)
            End If
            Return JBoolean_S.jc().FALSE_
        End Try
        Return Null
    End Method
    

    Method validationInfo:String()
        Try
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            If ((Self.userName_QuoteRequest = Null) Or ((Self.userName_QuoteRequest).Length < 4)) Or ((Self.userName_QuoteRequest).Length > 250) Then
                stringBuffer.append("Please enter a User Name with more than 4 characters.<br>")
            End If
            If ((Self.projectInfo_QuoteRequest = Null) Or ((Self.projectInfo_QuoteRequest).Length < 0)) Or ((Self.projectInfo_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append(("Please enter Project Info with less than " + String(AbSqlData_S.jc().MAXBLOB)) + " characters.<br>")
            End If
            If ((Self.userComments_QuoteRequest = Null) Or ((Self.userComments_QuoteRequest).Length < 0)) Or ((Self.userComments_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append(("Please enter User Comments with less than " + String(AbSqlData_S.jc().MAXBLOB)) + " characters.<br>")
            End If
            If ((Self.budget_QuoteRequest = Null) Or ((Self.budget_QuoteRequest).Length < 0)) Or ((Self.budget_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append(("Please enter Budget with less than " + String(AbSqlData_S.jc().MAXBLOB)) + " characters.<br>")
            End If
            If ((Self.timeFrame_QuoteRequest = Null) Or ((Self.timeFrame_QuoteRequest).Length < 0)) Or ((Self.timeFrame_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append(("Please enter time frame with less than " + String(AbSqlData_S.jc().MAXBLOB)) + " characters.<br>")
            End If
            If ((Self.comments_QuoteRequest = Null) Or ((Self.comments_QuoteRequest).Length < 0)) Or ((Self.comments_QuoteRequest).Length > AbSqlData_S.jc().MAXBLOB) Then
                stringBuffer.append(("Please enter comments with less than " + String(AbSqlData_S.jc().MAXBLOB)) + " characters.<br>")
            End If
            Return stringBuffer.toString()
        Catch e:Exception
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put("Failed to generate validation error info", Self, "validationInfo()", e)
            End If
            Return "Error Validating Form"
        End Try
        Return ""
    End Method
    

    Method toVector:BasicArrayList()
        Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
        values.add(Self.id_QuoteRequest)
        values.add(Self.userName_QuoteRequest)
        values.add(Self.projectInfo_QuoteRequest)
        values.add(Self.userComments_QuoteRequest)
        values.add(Self.budget_QuoteRequest)
        values.add(Self.timeFrame_QuoteRequest)
        values.add(Self.comments_QuoteRequest)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.add(time)
        values.add(time)
        Return values
    End Method
    

    Method toHashMap:HashMap()
        Local quoteRequestData_l:QuoteRequestData = QuoteRequestData_S.getInstance()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(UserData_S.jc().USERNAME, Self.userName_QuoteRequest)
        values.put(quoteRequestData_l.PROJECT_INFO, Self.projectInfo_QuoteRequest)
        values.put(quoteRequestData_l.CUSTOMER_COMMENTS, Self.userComments_QuoteRequest)
        values.put(quoteRequestData_l.BUDGET, Self.budget_QuoteRequest)
        values.put(quoteRequestData_l.TIMEFRAME, Self.timeFrame_QuoteRequest)
        values.put(quoteRequestData_l.COMMENTS, Self.comments_QuoteRequest)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return values
    End Method
    

    Method setUserName(value:String)
        Self.userName_QuoteRequest = value
    End Method
    

    Method setProjectInfo(value:String)
        Self.projectInfo_QuoteRequest = value
    End Method
    

    Method setUserComments(value:String)
        Self.userComments_QuoteRequest = value
    End Method
    

    Method setBudget(value:String)
        Self.budget_QuoteRequest = value
    End Method
    

    Method setTimeFrame(value:String)
        Self.timeFrame_QuoteRequest = value
    End Method
    

    Method setComments(value:String)
        Self.comments_QuoteRequest = value
        Local stringUtil_l:StringUtil = StringUtil_S.getInstance()
        If Self.comments_QuoteRequest = Null Then
            Self.comments_QuoteRequest = stringUtil_l.EMPTY_STRING
        End If
    End Method
    

    Method getUserName:String()
        Return Self.userName_QuoteRequest
    End Method
    

    Method getProjectInfo:String()
        Return Self.projectInfo_QuoteRequest
    End Method
    

    Method getUserComments:String()
        Return Self.userComments_QuoteRequest
    End Method
    

    Method getBudget:String()
        Return Self.budget_QuoteRequest
    End Method
    

    Method getTimeFrame:String()
        Return Self.timeFrame_QuoteRequest
    End Method
    

    Method getComments:String()
        Return Self.comments_QuoteRequest
    End Method
End Type

Type QuoteRequest_S
    Global jinst:QuoteRequest_S

    Function jc:QuoteRequest_S()
        If jinst = Null Then
            jinst = New QuoteRequest_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

