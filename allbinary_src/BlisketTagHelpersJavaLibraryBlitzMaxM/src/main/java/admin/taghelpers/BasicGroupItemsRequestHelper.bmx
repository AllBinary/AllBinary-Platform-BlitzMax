' Generated Code Do Not Modify
' package admin.taghelpers
' juses ModifyTable LogUtil BasicItemData HttpServletRequest HashMap PageContext BasicGroupItemData EntryData StdUtil Calendar JLong BasicArrayListD BasicArrayList BasicGroupItemsEntityFactory LogConfigTypes LogConfigTypeFactory Exception StringMaker CommonSeps

Type BasicGroupItemsRequestHelper Extends ModifyTable
    Field logUtil_t:LogUtil
    Field basicItemData_t:BasicItemData
    Field request_BasicGroupItemsRequestHelper:HttpServletRequest
    Field id_BasicGroupItemsRequestHelper:String
    Field itemOne_BasicGroupItemsRequestHelper:String
    Field itemTwo_BasicGroupItemsRequestHelper:String
    Field itemThree_BasicGroupItemsRequestHelper:String
    Field itemFour_BasicGroupItemsRequestHelper:String
    Field itemFive_BasicGroupItemsRequestHelper:String
    Field itemSix_BasicGroupItemsRequestHelper:String
    Field itemSeven_BasicGroupItemsRequestHelper:String
    Field itemEight_BasicGroupItemsRequestHelper:String
    Field itemNine_BasicGroupItemsRequestHelper:String
    Field itemTen_BasicGroupItemsRequestHelper:String
    Field timeEntered_BasicGroupItemsRequestHelper:String
    Field lastModified_BasicGroupItemsRequestHelper:String

    ' Java field initializers and instance blocks run after the super constructor
    Method jfields_BasicGroupItemsRequestHelper()
        Self.logUtil_t = LogUtil_S.getInstance()
        Self.basicItemData_t = BasicItemData_S.getInstance()
    End Method
    

    Method jinit_BasicGroupItemsRequestHelper:BasicGroupItemsRequestHelper(hashMap_l:HashMap, pageContext_l:PageContext)
        Self.jinit_ModifyTable()
        Self.jfields_BasicGroupItemsRequestHelper()
        Self.request_BasicGroupItemsRequestHelper = HttpServletRequest(pageContext_l.getRequest())
        Self.getFormData()
        Return Self
    End Method
    

    Method getFormData()
        Self.id_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(Self.basicItemData_t.ID)
        Self.itemOne_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_ONE)
        Self.itemTwo_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_TWO)
        Self.itemThree_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_THREE)
        Self.itemFour_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_FOUR)
        Self.itemFive_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_FIVE)
        Self.itemSix_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_SIX)
        Self.itemSeven_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_SEVEN)
        Self.itemEight_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_EIGHT)
        Self.itemNine_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_NINE)
        Self.itemTen_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(BasicGroupItemData_S.jc().ITEM_TEN)
        Self.timeEntered_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(EntryData_S.getInstance().TIMECREATED)
        Self.lastModified_BasicGroupItemsRequestHelper = Self.request_BasicGroupItemsRequestHelper.getParameter(EntryData_S.getInstance().LASTMODIFIED)
    End Method
    

    Method getHashMap:HashMap()
        Local values:HashMap = StdUtil_S.getInstance().createHashMap()
        values.put(Self.basicItemData_t.ID, Self.id_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_ONE, Self.itemOne_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_TWO, Self.itemTwo_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_THREE, Self.itemThree_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_FOUR, Self.itemFour_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_FIVE, Self.itemFive_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_SIX, Self.itemSix_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_SEVEN, Self.itemSeven_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_EIGHT, Self.itemEight_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_NINE, Self.itemNine_BasicGroupItemsRequestHelper)
        values.put(BasicGroupItemData_S.jc().ITEM_TEN, Self.itemTen_BasicGroupItemsRequestHelper)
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
            values.add(Self.id_BasicGroupItemsRequestHelper)
            values.add(Self.itemOne_BasicGroupItemsRequestHelper)
            values.add(Self.itemTwo_BasicGroupItemsRequestHelper)
            values.add(Self.itemThree_BasicGroupItemsRequestHelper)
            values.add(Self.itemFour_BasicGroupItemsRequestHelper)
            values.add(Self.itemFive_BasicGroupItemsRequestHelper)
            values.add(Self.itemSix_BasicGroupItemsRequestHelper)
            values.add(Self.itemSeven_BasicGroupItemsRequestHelper)
            values.add(Self.itemEight_BasicGroupItemsRequestHelper)
            values.add(Self.itemNine_BasicGroupItemsRequestHelper)
            values.add(Self.itemTen_BasicGroupItemsRequestHelper)
            values.add(time)
            values.add(time)
            BasicGroupItemsEntityFactory_S.getInstance().getBasicGroupItemsEntityInstance().insert(values)
            Local success:String = ("Successfully inserted " + Self.id_BasicGroupItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(success, Self, "insert()")
            End If
            Return success
        Catch e:Exception
            Local error:String = ("Failed to insert " + Self.id_BasicGroupItemsRequestHelper) + " into items table"
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "inserts()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
    

    Method delete_:String()
        Try
            BasicGroupItemsEntityFactory_S.getInstance().getBasicGroupItemsEntityInstance().delete_(Self.id_BasicGroupItemsRequestHelper)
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
            BasicGroupItemsEntityFactory_S.getInstance().getBasicGroupItemsEntityInstance().update(values)
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGS) Then
                Self.logUtil_t.putF(New StringMaker.jinit_StringMaker().append(Self.id_BasicGroupItemsRequestHelper).append(CommonSeps_S.getInstance().SPACE).append(success).toString(), Self, "update()")
            End If
            Return success
        Catch e:Exception
            Local error:String = "Failed to update: " + Self.id_BasicGroupItemsRequestHelper
            If LogConfigTypes_S.jc().LOGGING.contains(LogConfigTypeFactory_S.getInstance().SQLTAGSERROR) Then
                Self.logUtil_t.put(Self.commonStrings_t.EXCEPTION, Self, "update()", e)
            End If
            Return error
        End Try
        Return ""
    End Method
End Type

Type BasicGroupItemsRequestHelper_S
    Global jinst:BasicGroupItemsRequestHelper_S

    Function jc:BasicGroupItemsRequestHelper_S()
        If jinst = Null Then
            jinst = New BasicGroupItemsRequestHelper_S
            jinst.jclinit()
        End If
        Return jinst
    End Function

    Method jclinit()
    End Method
End Type

