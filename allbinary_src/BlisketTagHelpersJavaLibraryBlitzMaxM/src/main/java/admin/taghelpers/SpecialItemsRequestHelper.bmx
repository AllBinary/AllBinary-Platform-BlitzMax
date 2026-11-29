' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData HttpServletRequest HashMap PageContext EntryData SpecialItemData StdUtil Calendar JLong BasicArrayListD BasicArrayList SpecialItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception StringMaker CommonSeps

Type SpecialItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field request_SpecialItemsRequestHelper:HttpServletRequest
    Field id_SpecialItemsRequestHelper:String
    Field enabled_SpecialItemsRequestHelper:String
    Field number_SpecialItemsRequestHelper:String
    Field startTime_SpecialItemsRequestHelper:String
    Field endTime_SpecialItemsRequestHelper:String
    Field price_SpecialItemsRequestHelper:String
    Field timeEntered_SpecialItemsRequestHelper:String
    Field lastModified_SpecialItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_SpecialItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_SpecialItemsRequestHelper:SpecialItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_SpecialItemsRequestHelper()
        Self.request_SpecialItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.number_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(Self.basicItemData_t.NUMBER)
        Self.enabled_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(EntryData_S.getInstance().ENABLE)
        Self.startTime_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(SpecialItemData_S.jc().START_TIME)
        Self.endTime_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(SpecialItemData_S.jc().END_TIME)
        Self.price_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(Self.basicItemData_t.PRICE)
        Self.timeEntered_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(EntryData_S.getInstance().TIMECREATED)
        Self.lastModified_SpecialItemsRequestHelper = Self.request_SpecialItemsRequestHelper.getParameter(EntryData_S.getInstance().LASTMODIFIED)
    End Method
    

    Method getHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(Self.basicItemData_t.ID, Self.id_SpecialItemsRequestHelper)
        values.put(Self.basicItemData_t.NUMBER, Self.number_SpecialItemsRequestHelper)
        values.put(EntryData_S.getInstance().ENABLE, Self.enabled_SpecialItemsRequestHelper)
        values.put(SpecialItemData_S.jc().START_TIME, Self.startTime_SpecialItemsRequestHelper)
        values.put(SpecialItemData_S.jc().END_TIME, Self.endTime_SpecialItemsRequestHelper)
        values.put(Self.basicItemData_t.PRICE, Self.price_SpecialItemsRequestHelper)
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
            values.add(Self.id_SpecialItemsRequestHelper)
            values.add(Self.number_SpecialItemsRequestHelper)
            values.add(Self.enabled_SpecialItemsRequestHelper)
            values.add(Self.startTime_SpecialItemsRequestHelper)
            values.add(Self.endTime_SpecialItemsRequestHelper)
            values.add(Self.price_SpecialItemsRequestHelper)
            values.add(time)
            values.add(time)
            SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance().insert(values)
            Local success:String = ("Successfully inserted " + Self.id_SpecialItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.id_SpecialItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance().delete_(Self.id_SpecialItemsRequestHelper)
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
            Local success:String = "Update Successful"
            Local values:HashMap = Self.getHashMap()
            SpecialItemsEntityFactory_S.getInstance().getSpecialItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.id_SpecialItemsRequestHelper).append(CommonSeps_S.getInstance().SPACE).append(success).toString(), Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.id_SpecialItemsRequestHelper
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type SpecialItemsRequestHelper_S
    Global jinst:SpecialItemsRequestHelper_S

    Function jc:SpecialItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New SpecialItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

