' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData HttpServletRequest HashMap PageContext DynamicObjectData CustomItemData EntryData StdUtil Calendar JLong BasicArrayListD BasicArrayList CustomItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception StringMaker CommonSeps

Type CustomItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field request_CustomItemsRequestHelper:HttpServletRequest
    Field id_CustomItemsRequestHelper:String
    Field className_CustomItemsRequestHelper:String
    Field packageName_CustomItemsRequestHelper:String
    Field timeEntered_CustomItemsRequestHelper:String
    Field lastModified_CustomItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_CustomItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_CustomItemsRequestHelper:CustomItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_CustomItemsRequestHelper()
        Self.request_CustomItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_CustomItemsRequestHelper = Self.request_CustomItemsRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.className_CustomItemsRequestHelper = Self.request_CustomItemsRequestHelper.getParameter(DynamicObjectData_S.jc().NAME)
        Self.packageName_CustomItemsRequestHelper = Self.request_CustomItemsRequestHelper.getParameter(CustomItemData_S.jc().PACKAGE)
        Self.timeEntered_CustomItemsRequestHelper = Self.request_CustomItemsRequestHelper.getParameter(EntryData_S.getInstance().TIMECREATED)
        Self.lastModified_CustomItemsRequestHelper = Self.request_CustomItemsRequestHelper.getParameter(EntryData_S.getInstance().LASTMODIFIED)
    End Method
    

    Method getHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(Self.basicItemData_t.ID, Self.id_CustomItemsRequestHelper)
        values.put(DynamicObjectData_S.jc().NAME, Self.className_CustomItemsRequestHelper)
        values.put(CustomItemData_S.jc().PACKAGE, Self.packageName_CustomItemsRequestHelper)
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
            values.add(Self.id_CustomItemsRequestHelper)
            values.add(Self.className_CustomItemsRequestHelper)
            values.add(Self.packageName_CustomItemsRequestHelper)
            values.add(time)
            values.add(time)
            CustomItemsEntityFactory_S.getInstance().getCustomItemsEntityInstance().insert(values)
            Local success:String = ("Successfully inserted " + Self.id_CustomItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.id_CustomItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            CustomItemsEntityFactory_S.getInstance().getCustomItemsEntityInstance().delete_(Self.id_CustomItemsRequestHelper)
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
            CustomItemsEntityFactory_S.getInstance().getCustomItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.id_CustomItemsRequestHelper).append(CommonSeps_S.getInstance().SPACE).append(success).toString(), Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.id_CustomItemsRequestHelper
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type CustomItemsRequestHelper_S
    Global jinst:CustomItemsRequestHelper_S

    Function jc:CustomItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New CustomItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

