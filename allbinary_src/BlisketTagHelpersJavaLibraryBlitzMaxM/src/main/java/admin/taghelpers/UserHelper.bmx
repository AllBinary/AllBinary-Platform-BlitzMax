' Generated Code Do Not Modify
' package admin.taghelpers
' juses Table LogUtil HashMap PageContext HttpServletRequest Portion URLGLOBALS FREEBLISKET_PATH_GLOBALS Exception RequestParams UserName UserEntityFactory UserData StringMaker LogConfigTypes LogConfigTypeFactory NewUserFactory UserInterface EntryData StringValidationUtil BasicArrayList AbSqlTableUtil

Type UserHelper Extends Table
    Field logUtil_t:LogUtil
    Field hashMap_UserHelper_t:HashMap
    Field pageContext_UserHelper_t:PageContext
    Field request_UserHelper:HttpServletRequest
    Field path_UserHelper:String
    Field portion_UserHelper_t:Portion

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_UserHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
    End Method
    

    Method jinit_UserHelper:UserHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_Table()
        Self.jfields_UserHelper()
        Self.hashMap_UserHelper_t = hashMap_l
        Self.pageContext_UserHelper_t = pageContext_l
        Self.request_UserHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.path_UserHelper = URLGLOBALS_S.getMainPath() + FREEBLISKET_PATH_GLOBALS_S.getInstance().XSLPATH
        Self.portion_UserHelper_t = New Portion.jinit_Portion(hashMap_l)
        Return Self
    End Method
    

    Method delete_:String()
        Try
            Local requestHashMap:HashMap = New RequestParams.jinit_RequestParams(Self.request_UserHelper).toHashMap()
            Local userName_l:UserName = New UserName.jinit_UserName(requestHashMap)
            UserEntityFactory_S.getInstance().deleteWhere(UserData_S.jc().USERNAME, userName_l.get())
            Local stringBuffer:StringMaker = New StringMaker.jinit_StringMaker()
            stringBuffer.append("Successfully Removed the user with ")
            stringBuffer.append(UserData_S.jc().USERNAME)
            stringBuffer.append("=")
            stringBuffer.append(userName_l.get())
            stringBuffer.append(" from to the user table")
            Local success:String = stringBuffer.toString()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to remove user with " + UserData_S.jc().USERNAME) + " from User table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method insert:String()
        Try
            Local userInterface_l:UserInterface = NewUserFactory_S.getInstance(Self.request_UserHelper, Self.hashMap_UserHelper_t)
            Local enable:String = String(Self.hashMap_UserHelper_t.get(EntryData_S.getInstance().ENABLE))
            If (Not StringValidationUtil_S.getInstance().isEmpty(enable)) Then
                userInterface_l.setEnable(enable)
            End If
            Local values:BasicArrayList = userInterface_l.toVector()
            UserEntityFactory_S.getInstance().insert(values)
            Local success:String = "New User Successfully added to the Users Table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "add()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add User"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "add()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local user:UserInterface = NewUserFactory_S.getInstance(Self.request_UserHelper, Self.hashMap_UserHelper_t)
            Local values:HashMap = user.toHashMap()
            UserEntityFactory_S.getInstance().update(user.getUserName(), values)
            Local success:String = "New User Successfully added to the Users Table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to add User"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method drop:String()
        Try
            Local success:String = UserEntityFactory_S.getInstance().dropTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF(success, Self, Self.commonStrings_t.DROP)
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to drop user table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, Self.commonStrings_t.DROP, e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method create:String()
        Try
            Local success:String = UserEntityFactory_S.getInstance().createTable()
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF(success, Self, "create()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to create user table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "create()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method restore:String()
        Try
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().restoreTable(UserEntityFactory_S.getInstance(), Self.portion_UserHelper_t)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "restore()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to restore backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "restore()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method backup:String()
        Try
            Local success:String = "Restore Successful"
            Local result:String = AbSqlTableUtil_S.getInstance().backupTable(UserEntityFactory_S.getInstance())
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPER) Then
                Self.logUtil_t.putF(success, Self, "backup()")
            End If
            Return result
        Catch e:Exception
            Local error:String = "Failed to make backup"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().TAGHELPERERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "backup()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type UserHelper_S
    Global jinst:UserHelper_S

    Function jc:UserHelper_S()
        If jinst = Null Then
            jinst = New UserHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

