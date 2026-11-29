' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData HttpServletRequest HashMap PageContext EntryData PermissionItemData StdUtil Calendar JLong BasicArrayListD BasicArrayList PermissionItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception StringMaker CommonSeps

Type PermissionItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field request_PermissionItemsRequestHelper:HttpServletRequest
    Field id_PermissionItemsRequestHelper:String
    Field enabled_PermissionItemsRequestHelper:String
    Field number_PermissionItemsRequestHelper:String
    Field who_PermissionItemsRequestHelper:String
    Field what_PermissionItemsRequestHelper:String
    Field type__PermissionItemsRequestHelper:String
    Field remoteAddr_PermissionItemsRequestHelper:String
    Field startTime_PermissionItemsRequestHelper:String
    Field endTime_PermissionItemsRequestHelper:String
    Field price_PermissionItemsRequestHelper:String
    Field timeEntered_PermissionItemsRequestHelper:String
    Field lastModified_PermissionItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_PermissionItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_PermissionItemsRequestHelper:PermissionItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_PermissionItemsRequestHelper()
        Self.request_PermissionItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.number_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(Self.basicItemData_t.NUMBER)
        Self.enabled_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(EntryData_S.getInstance().ENABLE)
        Self.who_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(PermissionItemData_S.jc().WHO)
        Self.what_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(PermissionItemData_S.jc().WHAT)
        Self.type__PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(PermissionItemData_S.jc().TYPE_)
        Self.remoteAddr_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(PermissionItemData_S.jc().REMOTE_ADDR)
        Self.startTime_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(PermissionItemData_S.jc().START_TIME)
        Self.endTime_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(PermissionItemData_S.jc().END_TIME)
        Self.price_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(Self.basicItemData_t.PRICE)
        Self.timeEntered_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(EntryData_S.getInstance().TIMECREATED)
        Self.lastModified_PermissionItemsRequestHelper = Self.request_PermissionItemsRequestHelper.getParameter(EntryData_S.getInstance().LASTMODIFIED)
    End Method
    

    Method getHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(Self.basicItemData_t.ID, Self.id_PermissionItemsRequestHelper)
        values.put(Self.basicItemData_t.NUMBER, Self.number_PermissionItemsRequestHelper)
        values.put(EntryData_S.getInstance().ENABLE, Self.enabled_PermissionItemsRequestHelper)
        values.put(PermissionItemData_S.jc().WHO, Self.who_PermissionItemsRequestHelper)
        values.put(PermissionItemData_S.jc().WHAT, Self.what_PermissionItemsRequestHelper)
        values.put(PermissionItemData_S.jc().TYPE_, Self.type__PermissionItemsRequestHelper)
        values.put(PermissionItemData_S.jc().REMOTE_ADDR, Self.remoteAddr_PermissionItemsRequestHelper)
        values.put(PermissionItemData_S.jc().START_TIME, Self.startTime_PermissionItemsRequestHelper)
        values.put(PermissionItemData_S.jc().END_TIME, Self.endTime_PermissionItemsRequestHelper)
        values.put(Self.basicItemData_t.PRICE, Self.price_PermissionItemsRequestHelper)
        Local calendar_l:Calendar = Calendar_S.getInstance()
        Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
        values.put(EntryData_S.getInstance().LASTMODIFIED, time)
        Return values
    End Method
    

    Method insert:String()
        Try
            Local calendar_l:Calendar = Calendar_S.getInstance()
            Local time:String = JR.newString(New JLong.jinit_JLong(calendar_l.getTimeInMillis()).toString())
            Local values:BasicArrayList = New BasicArrayListD.jinit_BasicArrayListD()
            values.add(Self.id_PermissionItemsRequestHelper)
            values.add(Self.number_PermissionItemsRequestHelper)
            values.add(Self.enabled_PermissionItemsRequestHelper)
            values.add(Self.who_PermissionItemsRequestHelper)
            values.add(Self.what_PermissionItemsRequestHelper)
            values.add(Self.type__PermissionItemsRequestHelper)
            values.add(Self.remoteAddr_PermissionItemsRequestHelper)
            values.add(Self.startTime_PermissionItemsRequestHelper)
            values.add(Self.endTime_PermissionItemsRequestHelper)
            values.add(Self.price_PermissionItemsRequestHelper)
            values.add(time)
            values.add(time)
            PermissionItemsEntityFactory_S.getInstance().getPermissionItemsEntityInstance().insert(values)
            Local success:String = ("Successfully inserted " + Self.id_PermissionItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.id_PermissionItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            PermissionItemsEntityFactory_S.getInstance().getPermissionItemsEntityInstance().delete_(Self.id_PermissionItemsRequestHelper)
            Local success:String = "Successfully deleted"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "delete()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to delete"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "delete()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method update:String()
        Try
            Local success:String = "Update Pricing Successful"
            Local values:HashMap = Self.getHashMap()
            PermissionItemsEntityFactory_S.getInstance().getPermissionItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.id_PermissionItemsRequestHelper).append(CommonSeps_S.getInstance().SPACE).append(success).toString(), Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.id_PermissionItemsRequestHelper
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type PermissionItemsRequestHelper_S
    Global jinst:PermissionItemsRequestHelper_S

    Function jc:PermissionItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New PermissionItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

